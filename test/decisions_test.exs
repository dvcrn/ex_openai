defmodule ExOpenAI.DecisionsTest do
  use ExUnit.Case, async: false

  alias ExOpenAI.Components.{
    AnswerResourceChoice,
    AnswerResourcePredicate,
    AnswerResourceRefusal,
    DecisionResponse,
    ResponseUsageResource
  }

  defmodule CaptureClient do
    def api_call(method, url, body, content_type, _opts, convert) do
      send(self(), {:request, method, url, body, content_type})
      convert.({:ok, Process.get(:decision_response)})
    end
  end

  setup do
    previous = Application.fetch_env(:ex_openai, :http_client)
    Application.put_env(:ex_openai, :http_client, CaptureClient)

    on_exit(fn ->
      case previous do
        {:ok, value} -> Application.put_env(:ex_openai, :http_client, value)
        :error -> Application.delete_env(:ex_openai, :http_client)
      end
    end)
  end

  # The createDecision example from docs.yaml only answers a predicate, so the
  # choice and refusal answers follow AnswerResourceChoice and AnswerResourceRefusal.
  defp spec_response do
    "lib/ex_openai/docs/docs.yaml"
    |> YamlElixir.read_from_file!()
    |> get_in(["paths", "/decisions", "post", "x-oaiMeta", "examples", "response"])
    |> Jason.decode!()
    |> Map.update!("answers", fn answers ->
      answers ++
        [
          %{
            "type" => "choice",
            "name" => "category",
            "choice" => "shipping",
            "probabilities" => [
              %{"value" => "shipping", "probability" => 0.8},
              %{"value" => "billing", "probability" => 0.2}
            ],
            "confidence" => 0.8
          },
          %{"type" => "refusal", "name" => nil}
        ]
    end)
  end

  test "create_decision posts the questions and converts each answer type" do
    Process.put(:decision_response, spec_response())

    questions = [
      %{
        type: :predicate,
        name: "damaged",
        instructions: "Does the customer report a damaged item?"
      },
      %{
        type: :choice,
        name: "category",
        instructions: "Which team should handle this?",
        choices: [%{value: "shipping"}, %{value: "billing"}]
      },
      %{type: :predicate, instructions: "Is the customer asking for a refund?"}
    ]

    assert {:ok, %DecisionResponse{} = response} =
             ExOpenAI.Decisions.create_decision(
               "The package arrived with a broken screen.",
               "gpt-6-luna",
               questions,
               safety_identifier: "user-1"
             )

    assert_received {:request, :post, "/decisions", body, :"application/json"}

    assert Enum.sort(body) == [
             input: "The package arrived with a broken screen.",
             model: "gpt-6-luna",
             questions: questions,
             safety_identifier: "user-1"
           ]

    assert [
             %AnswerResourcePredicate{type: :predicate, name: "damaged", probability: 0.95},
             %AnswerResourceChoice{type: :choice, choice: "shipping", confidence: 0.8},
             %AnswerResourceRefusal{type: :refusal, name: nil}
           ] = response.answers

    assert %ResponseUsageResource{input_tokens: 42, total_tokens: 42} = response.usage
  end
end
