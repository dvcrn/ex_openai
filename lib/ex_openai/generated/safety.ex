defmodule ExOpenAI.Safety do
  @moduledoc """
  Functions for the OpenAI safety API.
  """
  (
    @doc """
    Get project safety alert

    Get a safety alert belonging to the authenticated API project.

    ## Parameters

    * `:id` - **required** - `String.t()`
      Project safety alert ID
      Constraints: maxLength: 38
    """
    (
      @type getprojectsafetyalert_opt() :: ExOpenAI.request_option()
      @spec getprojectsafetyalert(id :: String.t(), opts :: [getprojectsafetyalert_opt()]) ::
              {:ok, ExOpenAI.Components.SafetyAlertResource.t()} | {:error, any()}
    )

    def getprojectsafetyalert(id, opts \\ []) do
      url = "/safety/alerts/{id}"
      url = String.replace(url, "{id}", to_string(id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SafetyAlertResource"}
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
    Get safety case

    Get a safety case by ID.

    ## Parameters

    * `:id` - **required** - `String.t()`
      Safety case ID
      Constraints: maxLength: 128
    """
    (
      @type getsafetycase_opt() :: ExOpenAI.request_option()
      @spec getsafetycase(id :: String.t(), opts :: [getsafetycase_opt()]) ::
              {:ok, ExOpenAI.Components.SafetyCaseResource.t()} | {:error, any()}
    )

    def getsafetycase(id, opts \\ []) do
      url = "/safety/cases/{id}"
      url = String.replace(url, "{id}", to_string(id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SafetyCaseResource"}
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
