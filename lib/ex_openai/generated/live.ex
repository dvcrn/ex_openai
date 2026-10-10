defmodule ExOpenAI.Live do
  @moduledoc """
  Functions for the OpenAI live API.
  """
  (
    @doc """
    Create session

    Create a Live WebRTC session or place an outbound SIP call. Start with the
    [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) for session configuration
    and [Telephony and SIP](https://developers.openai.com/api/docs/guides/voice-sip?api=live#place-an-outbound-call)
    for trunk setup and call monitoring.

    Set transport.type to `webrtc` and supply an SDP offer, or set it to `sip`
    and supply an E.164 destination and trunk credentials. Outbound SIP calling
    must be enabled for your organization.
    Ringing is limited to 3 minutes and connected calls to 2 hours; these limits
    are not configurable in the request.

    Returns `201 Created` after session initialization. WebRTC responses include an
    SDP answer. SIP responses do not wait for the callee to answer. Attach a
    sideband connection using session.id to monitor SIP call progress.

    Each SIP request creates a new call. If a request times out or the connection
    fails, retry with caution: the original request may have succeeded, and a
    retry can place another call.

    ## Parameters

    * `session` - **required** - `ExOpenAI.Components.LiveMediaSessionCreateParams.input()`
      Startup configuration for the Live session.

    * `transport` - **required** - `ExOpenAI.Components.LiveWebRTCTransport.input() | ExOpenAI.Components.LiveSIPTransport.input()`
      WebRTC transport with an SDP offer, or SIP transport with a destination and per-call trunk credentials.
    """
    (
      @type create_live_opt() :: ExOpenAI.request_option()
      @spec create_live(
              session :: ExOpenAI.Components.LiveMediaSessionCreateParams.input(),
              transport ::
                ExOpenAI.Components.LiveWebRTCTransport.input()
                | ExOpenAI.Components.LiveSIPTransport.input(),
              opts :: [create_live_opt()]
            ) :: {:ok, ExOpenAI.Components.LiveSessionCreateResponse.t()} | {:error, any()}
    )

    def create_live(session, transport, opts \\ []) do
      url = "/live/sessions"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [session: session, transport: transport]
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/LiveSessionCreateResponse"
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
    Accept call

    Accept an incoming SIP call. Supply session with type live, the model, and startup configuration. Before accepting calls, follow the [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) to write frontend conversation instructions and a separate backend prompt. SIP media format is negotiated; omit audio.format.

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      Opaque Live session identifier from the creation response or incoming-call webhook. Preserve the returned value unchanged, including its prefix.

    * `session` - **required** - `ExOpenAI.Components.LiveCallAcceptSession.input()`
      Model and startup configuration for the Live session that answers the incoming SIP call.
    """
    (
      @type accept_live_session_opt() :: ExOpenAI.request_option()
      @spec accept_live_session(
              session :: ExOpenAI.Components.LiveCallAcceptSession.input(),
              session_id :: String.t(),
              opts :: [accept_live_session_opt()]
            ) :: {:ok, term()} | {:error, any()}
    )

    def accept_live_session(session, session_id, opts \\ []) do
      url = "/live/sessions/{session_id}/accept"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [session: session]
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(response, nil)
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
    Download recording

    Get Live session content

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the stored Live session to download. Use the session ID returned when the session started with storage enabled.
      Constraints: pattern: "^live_[A-Za-z0-9_-]{1,128}$"
    """
    (
      @type download_live_recording_opt() :: ExOpenAI.request_option()
      @spec download_live_recording(
              session_id :: String.t(),
              opts :: [download_live_recording_opt()]
            ) :: {:ok, binary()} | {:error, any()}
    )

    def download_live_recording(session_id, opts \\ []) do
      url = "/live/sessions/{session_id}/content"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      opts = Keyword.put(opts, :response_mode, :raw)
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{type: "string", format: "binary"}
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
    Fork session

    Fork a stored Live session onto a new WebRTC connection.

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the stored Live session to fork.

    * `transport` - **required** - `ExOpenAI.Components.LiveWebRTCTransport.input()`
      WebRTC transport with an SDP offer for the new connection to the forked session.

    ## Options

    * `session` - **optional** - `ExOpenAI.Components.LiveMediaSessionForkParams.input()`
      Optional configuration overrides for the new Live session. Omit this object or send an empty object to inherit the stored session's settings.
    """
    (
      @type fork_live_session_opt() ::
              {:session, ExOpenAI.Components.LiveMediaSessionForkParams.input()}
              | ExOpenAI.request_option()
      @spec fork_live_session(
              session_id :: String.t(),
              transport :: ExOpenAI.Components.LiveWebRTCTransport.input(),
              opts :: [fork_live_session_opt()]
            ) :: {:ok, ExOpenAI.Components.LiveCreateResponse.t()} | {:error, any()}
    )

    def fork_live_session(session_id, transport, opts \\ []) do
      url = "/live/sessions/{session_id}/fork"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [transport: transport]
      optional_body_params = Keyword.take(opts, [:session])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:session] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/LiveCreateResponse"}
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
    Hang up session

    End a SIP call identified by session_id.

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      Opaque Live session identifier from the creation response or incoming-call webhook. Preserve the returned value unchanged, including its prefix.
    """
    (
      @type hangup_live_session_opt() :: ExOpenAI.request_option()
      @spec hangup_live_session(session_id :: String.t(), opts :: [hangup_live_session_opt()]) ::
              {:ok, term()} | {:error, any()}
    )

    def hangup_live_session(session_id, opts \\ []) do
      url = "/live/sessions/{session_id}/hangup"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(response, nil)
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
    Transfer call

    Transfer a SIP call to another destination. Supply a nonblank target_uri for the SIP Refer-To header.

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      Opaque Live session identifier from the creation response or incoming-call webhook. Preserve the returned value unchanged, including its prefix.

    * `target_uri` - **required** - `:"Elixir.ExOpenAI.Components.target_uri".input()`
      Nonblank URI for the SIP Refer-To header, such as tel:+14155550123 or sip:agent@example.com.
      Constraints: minLength: 1, pattern: "\\\\S"
    """
    (
      @type refer_live_session_opt() :: ExOpenAI.request_option()
      @spec refer_live_session(
              session_id :: String.t(),
              target_uri :: :"Elixir.ExOpenAI.Components.target_uri".input(),
              opts :: [refer_live_session_opt()]
            ) :: {:ok, term()} | {:error, any()}
    )

    def refer_live_session(session_id, target_uri, opts \\ []) do
      url = "/live/sessions/{session_id}/refer"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [target_uri: target_uri]
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(response, nil)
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
    Reject call

    Reject an incoming SIP call. Send a required SIP rejection status_code between 300 and 699.

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      Opaque Live session identifier from the creation response or incoming-call webhook. Preserve the returned value unchanged, including its prefix.

    * `status_code` - **required** - `integer()`
      SIP rejection status sent to the caller. This field is required.
      Constraints: minimum: 300, maximum: 699
      Example: `486`
    """
    (
      @type reject_live_session_opt() :: ExOpenAI.request_option()
      @spec reject_live_session(
              session_id :: String.t(),
              status_code :: integer(),
              opts :: [reject_live_session_opt()]
            ) :: {:ok, term()} | {:error, any()}
    )

    def reject_live_session(session_id, status_code, opts \\ []) do
      url = "/live/sessions/{session_id}/reject"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [status_code: status_code]
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(response, nil)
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
