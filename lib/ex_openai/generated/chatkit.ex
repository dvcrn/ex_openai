defmodule ExOpenAI.Chatkit do
  @moduledoc """
  Functions for the OpenAI chatkit API.
  """
  (
    @doc """
    Create a ChatKit session

    Create a ChatKit session.

    ## Options

    * `chatkit_configuration` - **optional** - `ExOpenAI.Components.ChatkitConfigurationParam.input()`
      Optional overrides for ChatKit runtime configuration features

    * `expires_after` - **optional** - `ExOpenAI.Components.ExpiresAfterParam.input()`
      Optional override for session expiration timing in seconds from creation. Defaults to 10 minutes.

    * `rate_limits` - **optional** - `ExOpenAI.Components.RateLimitsParam.input()`
      Optional override for per-minute request limits. When omitted, defaults to 10.

    * `user` - **optional** - `String.t()`
      A free-form string that identifies your end user; ensures this Session can access other objects that have the same `user` scope.
      Constraints: minLength: 1

    * `workflow` - **optional** - `ExOpenAI.Components.WorkflowParam.input()`
      Workflow that powers the session.
    """
    (
      @type create_chat_session_method_opt() ::
              (((({:chatkit_configuration, ExOpenAI.Components.ChatkitConfigurationParam.input()}
                  | {:expires_after, ExOpenAI.Components.ExpiresAfterParam.input()})
                 | {:rate_limits, ExOpenAI.Components.RateLimitsParam.input()})
                | {:user, String.t()})
               | {:workflow, ExOpenAI.Components.WorkflowParam.input()})
              | ExOpenAI.request_option()
      @spec create_chat_session_method(opts :: [create_chat_session_method_opt()]) ::
              {:ok, ExOpenAI.Components.ChatSessionResource.t()} | {:error, any()}
    )

    def create_chat_session_method(opts \\ []) do
      url = "/chatkit/sessions"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []

      optional_body_params =
        Keyword.take(opts, [
          :chatkit_configuration,
          :expires_after,
          :rate_limits,
          :user,
          :workflow
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:chatkit_configuration, :expires_after, :rate_limits, :user, :workflow]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ChatSessionResource"}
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
    Cancel a ChatKit session

    Cancel an active ChatKit session and return its most recent metadata.

    Cancelling prevents new requests from using the issued client secret.

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      Unique identifier for the ChatKit session to cancel.
    """
    (
      @type cancel_chat_session_method_opt() :: ExOpenAI.request_option()
      @spec cancel_chat_session_method(
              session_id :: String.t(),
              opts :: [cancel_chat_session_method_opt()]
            ) :: {:ok, ExOpenAI.Components.ChatSessionResource.t()} | {:error, any()}
    )

    def cancel_chat_session_method(session_id, opts \\ []) do
      url = "/chatkit/sessions/{session_id}/cancel"
      url = String.replace(url, "{session_id}", to_string(session_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ChatSessionResource"}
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
    List ChatKit threads

    List ChatKit threads with optional pagination and user filters.

    ## Options

    * `:limit` - **optional** - `integer()`
      Maximum number of thread items to return. Defaults to 20.
      Constraints: minimum: 0, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.OrderEnum.input()`
      Sort order for results by creation time. Defaults to `desc`.

    * `:after` - **optional** - `String.t()`
      List items created after this thread item ID. Defaults to null for the first page.

    * `:before` - **optional** - `String.t()`
      List items created before this thread item ID. Defaults to null for the newest results.

    * `:user` - **optional** - `String.t()`
      Filter threads that belong to this user identifier. Defaults to null to return all users.
      Constraints: minLength: 1, maxLength: 512
    """
    (
      @type list_threads_method_opt() ::
              (((({:limit, integer()} | {:order, ExOpenAI.Components.OrderEnum.input()})
                 | {:after, String.t()})
                | {:before, String.t()})
               | {:user, String.t()})
              | ExOpenAI.request_option()
      @spec list_threads_method(opts :: [list_threads_method_opt()]) ::
              {:ok, ExOpenAI.Components.ThreadListResource.t()} | {:error, any()}
    )

    def list_threads_method(opts \\ []) do
      url = "/chatkit/threads"
      query_params = Keyword.take(opts, [:limit, :order, :after, :before, :user])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:after, :before, :limit, :order, :user] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ThreadListResource"}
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
    Delete a ChatKit thread

    Delete a ChatKit thread along with its items and stored attachments.

    ## Parameters

    * `:thread_id` - **required** - `String.t()`
      Identifier of the ChatKit thread to delete.
    """
    (
      @type delete_thread_method_opt() :: ExOpenAI.request_option()
      @spec delete_thread_method(thread_id :: String.t(), opts :: [delete_thread_method_opt()]) ::
              {:ok, ExOpenAI.Components.DeletedThreadResource.t()} | {:error, any()}
    )

    def delete_thread_method(thread_id, opts \\ []) do
      url = "/chatkit/threads/{thread_id}"
      url = String.replace(url, "{thread_id}", to_string(thread_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/DeletedThreadResource"}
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
    Retrieve a ChatKit thread

    Retrieve a ChatKit thread by its identifier.

    ## Parameters

    * `:thread_id` - **required** - `String.t()`
      Identifier of the ChatKit thread to retrieve.
    """
    (
      @type get_thread_method_opt() :: ExOpenAI.request_option()
      @spec get_thread_method(thread_id :: String.t(), opts :: [get_thread_method_opt()]) ::
              {:ok, ExOpenAI.Components.ThreadResource.t()} | {:error, any()}
    )

    def get_thread_method(thread_id, opts \\ []) do
      url = "/chatkit/threads/{thread_id}"
      url = String.replace(url, "{thread_id}", to_string(thread_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ThreadResource"}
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
    List ChatKit thread items

    List items that belong to a ChatKit thread.

    ## Parameters

    * `:thread_id` - **required** - `String.t()`
      Identifier of the ChatKit thread whose items are requested.

    ## Options

    * `:limit` - **optional** - `integer()`
      Maximum number of thread items to return. Defaults to 20.
      Constraints: minimum: 0, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.OrderEnum.input()`
      Sort order for results by creation time. Defaults to `desc`.

    * `:after` - **optional** - `String.t()`
      List items created after this thread item ID. Defaults to null for the first page.

    * `:before` - **optional** - `String.t()`
      List items created before this thread item ID. Defaults to null for the newest results.
    """
    (
      @type list_thread_items_method_opt() ::
              ((({:limit, integer()} | {:order, ExOpenAI.Components.OrderEnum.input()})
                | {:after, String.t()})
               | {:before, String.t()})
              | ExOpenAI.request_option()
      @spec list_thread_items_method(
              thread_id :: String.t(),
              opts :: [list_thread_items_method_opt()]
            ) :: {:ok, ExOpenAI.Components.ThreadItemListResource.t()} | {:error, any()}
    )

    def list_thread_items_method(thread_id, opts \\ []) do
      url = "/chatkit/threads/{thread_id}/items"
      url = String.replace(url, "{thread_id}", to_string(thread_id))
      query_params = Keyword.take(opts, [:limit, :order, :after, :before])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :before, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/ThreadItemListResource"}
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
