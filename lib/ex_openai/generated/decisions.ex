defmodule ExOpenAI.Decisions do
  @moduledoc """
  Functions for the OpenAI decisions API.
  """
  (
    @doc """
    Create a decision

    Use this endpoint to ask classification or scoring questions about the same input. You’ll get the answers back in the order you asked the questions.

    For text, you can pass a string. You can also send user messages containing `input_text` and `input_image` parts, with up to 128 images per request. Images can be base64 data URLs or publicly accessible HTTP(S) URLs. File IDs aren’t accepted. Other message roles, function calls, files, audio, and item references aren’t supported.

    Sometimes a question returns a refusal instead of an answer. The result has type `refusal` and includes the question’s name, or `null` if you didn’t give it one.

    ## Parameters

    * `input` - **required** - `ExOpenAI.Components.DecisionInput.input()`

    * `model` - **required** - `String.t()`
      Constraints: minLength: 0, maxLength: 1048576

    * `questions` - **required** - `list(ExOpenAI.Components.QuestionParam.input())`
      Constraints: minItems: 1, maxItems: 200

    ## Options

    * `safety_identifier` - **optional** - `String.t() | nil`
      Opaque caller-provided end-user identifier, scoped by the verified org. Match Responses' limit; this is never the authenticated user identity.
      Constraints: minLength: 0, maxLength: 128
    """
    (
      @type create_decision_opt() ::
              {:safety_identifier, String.t() | nil} | ExOpenAI.request_option()
      @spec create_decision(
              input :: ExOpenAI.Components.DecisionInput.input(),
              model :: String.t(),
              questions :: list(ExOpenAI.Components.QuestionParam.input()),
              opts :: [create_decision_opt()]
            ) :: {:ok, ExOpenAI.Components.DecisionResponse.t()} | {:error, any()}
    )

    def create_decision(input, model, questions, opts \\ []) do
      url = "/decisions"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [input: input, model: model, questions: questions]
      optional_body_params = Keyword.take(opts, [:safety_identifier])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:safety_identifier] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/DecisionResponse"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )
end
