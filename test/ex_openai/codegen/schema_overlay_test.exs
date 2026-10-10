defmodule ExOpenAI.Codegen.SchemaOverlayTest do
  use ExUnit.Case, async: true

  alias ExOpenAI.Codegen.{DocsParser, SchemaOverlay, SchemaResolver, SourceFileGenerator}
  alias ExOpenAI.Codegen.DocsParser.Schema

  # Upstream already defines this response, so the overlap checks run against
  # the real document.
  @addition %{
    "target" => ["paths", "/audio/transcriptions", "post", "responses", "200", "content"],
    "add" => %{"text/plain" => %{"schema" => %{"type" => "string"}}}
  }

  setup_all do
    yaml = File.read!("lib/ex_openai/docs/docs.yaml")

    %{
      raw: YamlElixir.read_from_string!(yaml),
      original: DocsParser.get_documentation(yaml),
      corrected: SourceFileGenerator.load_documentation()
    }
  end

  test "audio text formats come from upstream responses", context do
    for path <- ["/audio/transcriptions", "/audio/translations"] do
      corrected = context.corrected.paths[path].operations["post"]

      assert %Schema{type: "string"} =
               SchemaResolver.response_schema(corrected, :success, "text/plain")

      assert %Schema{one_of: alternatives} = SchemaResolver.response_schema(corrected)
      assert Enum.any?(alternatives, &match?(%Schema{type: "string"}, &1))
      assert Enum.any?(alternatives, &is_binary(&1.ref))

      assert SchemaResolver.response_schema(%{corrected | operation_id: "renamed"}) ==
               SchemaResolver.response_schema(corrected)
    end
  end

  test "all declared binary response formats preserve raw mode", context do
    for path <- ["/skills/{skill_id}/content", "/videos/{video_id}/content"] do
      operation = context.corrected.paths[path].operations["get"]
      assert %Schema{one_of: members} = schema = SchemaResolver.response_schema(operation)
      assert length(members) == 2
      assert SchemaResolver.raw_response?(schema)
    end
  end

  test "Assistants event envelopes are inferred from the upstream response schema", context do
    for path <- [
          "/threads/runs",
          "/threads/{thread_id}/runs",
          "/threads/{thread_id}/runs/{run_id}/submit_tool_outputs"
        ] do
      operation = context.corrected.paths[path].operations["post"]

      assert %Schema{ref: "#/components/schemas/AssistantStreamEvent"} =
               schema =
               SchemaResolver.response_schema(
                 %{operation | operation_id: "renamed"},
                 :success,
                 "text/event-stream"
               )

      assert SchemaResolver.event_envelope?(schema, context.corrected.components)
    end
  end

  test "speech streaming support comes from its upstream SSE response", context do
    operation = context.original.paths["/audio/speech"].operations["post"]

    assert SchemaResolver.sdk_stream_option?(
             %{operation | operation_id: "renamed"},
             context.original.components
           )

    schema = SchemaResolver.response_schema(operation, :success, "text/event-stream")
    refute SchemaResolver.event_envelope?(schema, context.original.components)
    assert context.corrected.paths["/audio/speech"] == context.original.paths["/audio/speech"]
  end

  test "payload event unions stay unwrapped", context do
    for name <- [
          "ResponseStreamEvent",
          "CreateSpeechResponseStreamEvent",
          "CreateChatCompletionStreamResponse"
        ] do
      refute SchemaResolver.event_envelope?(
               %Schema{ref: "#/components/schemas/" <> name},
               context.corrected.components
             )
    end
  end

  test "the bundled overlay parses and applies", context do
    assert SchemaOverlay.apply!(
             context.raw,
             YamlElixir.read_from_file!("lib/ex_openai/docs/overlay.yaml")
           ) ==
             context.raw
  end

  test "additions absent upstream are merged", context do
    target = @addition["target"]
    stripped = update_in(context.raw, target, &Map.delete(&1, "text/plain"))

    assert get_in(SchemaOverlay.apply!(stripped, [@addition]), target) ==
             get_in(context.raw, target)
  end

  test "upstream additions force review even when the value agrees", context do
    assert_raise ArgumentError, ~r/upstream already defines/, fn ->
      SchemaOverlay.apply!(context.raw, [@addition])
    end
  end

  test "upstream conflicts cannot be overwritten", context do
    updated =
      put_in(context.raw, @addition["target"] ++ ["text/plain"], %{
        "schema" => %{"type" => "object"}
      })

    assert_raise ArgumentError, ~r/upstream already defines/, fn ->
      SchemaOverlay.apply!(updated, [@addition])
    end
  end

  test "removed upstream targets force review", context do
    updated = update_in(context.raw, ["paths"], &Map.delete(&1, "/audio/transcriptions"))

    assert_raise ArgumentError, ~r/target no longer exists/, fn ->
      SchemaOverlay.apply!(updated, [@addition])
    end
  end
end
