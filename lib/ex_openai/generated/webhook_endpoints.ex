defmodule ExOpenAI.WebhookEndpoints do
  @moduledoc """
  Functions for the OpenAI webhook_endpoints API.
  """
  (
    @doc """
    List Webhook Endpoints

    Returns webhook endpoints for the authenticated project in newest-first order.

    ## Options

    * `:limit` - **optional** - `integer()`
      Maximum number of webhook endpoints to return. Defaults to 20.
      Constraints: minimum: 1, maximum: 100

    * `:after` - **optional** - `String.t() | nil`
      ID of the last webhook endpoint from the previous page.
    """
    (
      @type list_webhook_endpoints_opt() ::
              ({:limit, integer()} | {:after, String.t() | nil}) | ExOpenAI.request_option()
      @spec list_webhook_endpoints(opts :: [list_webhook_endpoints_opt()]) ::
              {:ok, ExOpenAI.Components.WebhookEndpointListResource.t()} | {:error, any()}
    )

    def list_webhook_endpoints(opts \\ []) do
      url = "/webhook_endpoints"
      query_params = Keyword.take(opts, [:limit, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/WebhookEndpointListResource"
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

  (
    @doc """
    Create Webhook Endpoint

    Creates a webhook endpoint for the authenticated project.

    ## Options

    * `event_types` - **optional** - `list(ExOpenAI.Components.ProjectEventTypeEnum.input())`
      The event types that trigger deliveries to this endpoint.
      Constraints: minItems: 1

    * `name` - **optional** - `String.t()`
      A human-readable name for the webhook endpoint.
      Constraints: minLength: 1, maxLength: 256

    * `url` - **optional** - `String.t()`
      The HTTPS URL that receives webhook deliveries.
      Constraints: maxLength: 2048, pattern: "^https://"
    """
    (
      @type create_webhook_endpoint_opt() ::
              (({:event_types, list(ExOpenAI.Components.ProjectEventTypeEnum.input())}
                | {:name, String.t()})
               | {:url, String.t()})
              | ExOpenAI.request_option()
      @spec create_webhook_endpoint(opts :: [create_webhook_endpoint_opt()]) ::
              {:ok, ExOpenAI.Components.WebhookEndpointWithSecretResource.t()} | {:error, any()}
    )

    def create_webhook_endpoint(opts \\ []) do
      url = "/webhook_endpoints"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:event_types, :name, :url])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:event_types, :name, :url] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/WebhookEndpointWithSecretResource"
          }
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

  (
    @doc """
    Delete Webhook Endpoint

    Deletes a webhook endpoint for the authenticated project.

    ## Parameters

    * `:webhook_endpoint_id` - **required** - `String.t()`
      The ID of the webhook endpoint to delete.
    """
    (
      @type delete_webhook_endpoint_opt() :: ExOpenAI.request_option()
      @spec delete_webhook_endpoint(
              webhook_endpoint_id :: String.t(),
              opts :: [delete_webhook_endpoint_opt()]
            ) :: {:ok, ExOpenAI.Components.DeletedWebhookEndpointResource.t()} | {:error, any()}
    )

    def delete_webhook_endpoint(webhook_endpoint_id, opts \\ []) do
      url = "/webhook_endpoints/{webhook_endpoint_id}"
      url = String.replace(url, "{webhook_endpoint_id}", to_string(webhook_endpoint_id))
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
            ref: "#/components/schemas/DeletedWebhookEndpointResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :delete,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve Webhook Endpoint

    Retrieves a webhook endpoint for the authenticated project.

    ## Parameters

    * `:webhook_endpoint_id` - **required** - `String.t()`
      The ID of the webhook endpoint to retrieve.
    """
    (
      @type retrieve_webhook_endpoint_opt() :: ExOpenAI.request_option()
      @spec retrieve_webhook_endpoint(
              webhook_endpoint_id :: String.t(),
              opts :: [retrieve_webhook_endpoint_opt()]
            ) :: {:ok, ExOpenAI.Components.WebhookEndpointBody.t()} | {:error, any()}
    )

    def retrieve_webhook_endpoint(webhook_endpoint_id, opts \\ []) do
      url = "/webhook_endpoints/{webhook_endpoint_id}"
      url = String.replace(url, "{webhook_endpoint_id}", to_string(webhook_endpoint_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/WebhookEndpointBody"}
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

  (
    @doc """
    Update Webhook Endpoint

    Updates a webhook endpoint for the authenticated project.

    ## Parameters

    * `:webhook_endpoint_id` - **required** - `String.t()`
      The ID of the webhook endpoint to update.

    ## Options

    * `event_types` - **optional** - `list(ExOpenAI.Components.ProjectEventTypeEnum.input())`
      The complete set of event types that should trigger deliveries.
      Constraints: minItems: 1

    * `name` - **optional** - `String.t()`
      A new human-readable name for the webhook endpoint.
      Constraints: minLength: 1, maxLength: 256

    * `url` - **optional** - `String.t()`
      A new HTTPS URL that receives webhook deliveries.
      Constraints: maxLength: 2048, pattern: "^https://"
    """
    (
      @type update_webhook_endpoint_opt() ::
              (({:event_types, list(ExOpenAI.Components.ProjectEventTypeEnum.input())}
                | {:name, String.t()})
               | {:url, String.t()})
              | ExOpenAI.request_option()
      @spec update_webhook_endpoint(
              webhook_endpoint_id :: String.t(),
              opts :: [update_webhook_endpoint_opt()]
            ) :: {:ok, ExOpenAI.Components.WebhookEndpointBody.t()} | {:error, any()}
    )

    def update_webhook_endpoint(webhook_endpoint_id, opts \\ []) do
      url = "/webhook_endpoints/{webhook_endpoint_id}"
      url = String.replace(url, "{webhook_endpoint_id}", to_string(webhook_endpoint_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:event_types, :name, :url])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:event_types, :name, :url] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/WebhookEndpointBody"}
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

  (
    @doc """
    Rotate Webhook Endpoint Signing Secret

    Rotates the signing secret for a webhook endpoint in the authenticated project.

    ## Parameters

    * `:webhook_endpoint_id` - **required** - `String.t()`
      The ID of the webhook endpoint whose signing secret will be rotated.

    ## Options

    * `keep_old_secret_active_for_24_hours` - **optional** - `boolean()`
      Whether to keep the previous signing secret valid for 24 hours after rotation. Defaults to false, which invalidates the previous secret immediately.
    """
    (
      @type rotate_webhook_endpoint_signing_secret_opt() ::
              {:keep_old_secret_active_for_24_hours, boolean()} | ExOpenAI.request_option()
      @spec rotate_webhook_endpoint_signing_secret(
              webhook_endpoint_id :: String.t(),
              opts :: [rotate_webhook_endpoint_signing_secret_opt()]
            ) ::
              {:ok, ExOpenAI.Components.WebhookEndpointWithSecretResource.t()} | {:error, any()}
    )

    def rotate_webhook_endpoint_signing_secret(webhook_endpoint_id, opts \\ []) do
      url = "/webhook_endpoints/{webhook_endpoint_id}/rotate_secret"
      url = String.replace(url, "{webhook_endpoint_id}", to_string(webhook_endpoint_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:keep_old_secret_active_for_24_hours])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:keep_old_secret_active_for_24_hours] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/WebhookEndpointWithSecretResource"
          }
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

  (
    @doc """
    Test Webhook Endpoint

    Sends a sample event to a webhook endpoint for the authenticated project.

    ## Parameters

    * `:webhook_endpoint_id` - **required** - `String.t()`
      The ID of the webhook endpoint to test.

    ## Options

    * `event_type` - **optional** - `ExOpenAI.Components.ProjectEventTypeEnum.input()`
      The event type to send as a sample delivery.
    """
    (
      @type test_webhook_endpoint_opt() ::
              {:event_type, ExOpenAI.Components.ProjectEventTypeEnum.input()}
              | ExOpenAI.request_option()
      @spec test_webhook_endpoint(
              webhook_endpoint_id :: String.t(),
              opts :: [test_webhook_endpoint_opt()]
            ) ::
              {:ok, ExOpenAI.Components.WebhookEndpointTestResultResource.t()} | {:error, any()}
    )

    def test_webhook_endpoint(webhook_endpoint_id, opts \\ []) do
      url = "/webhook_endpoints/{webhook_endpoint_id}/test"
      url = String.replace(url, "{webhook_endpoint_id}", to_string(webhook_endpoint_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:event_type])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:event_type] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/WebhookEndpointTestResultResource"
          }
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
