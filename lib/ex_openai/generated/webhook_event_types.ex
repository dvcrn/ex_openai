defmodule ExOpenAI.WebhookEventTypes do
  @moduledoc """
  Functions for the OpenAI webhook_event_types API.
  """
  (
    @doc """
    List Webhook Event Types

    Returns webhook event types visible to the authenticated project.
    """
    (
      @type list_webhook_event_types_opt() :: ExOpenAI.request_option()
      @spec list_webhook_event_types(opts :: [list_webhook_event_types_opt()]) ::
              {:ok, ExOpenAI.Components.WebhookEventTypeListResource.t()} | {:error, any()}
    )

    def list_webhook_event_types(opts \\ []) do
      url = "/webhook_event_types"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/WebhookEventTypeListResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )
end
