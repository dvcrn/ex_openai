defmodule ExOpenAI.Components.McpTransportConfigParamHttp do
  use ExOpenAI.Jason

  @moduledoc """
  Connects to an MCP server over HTTP.

  ## Fields

  * `:authorization` - **optional** - `String.t() | nil`
    The authorization value sent to the MCP server, if any.
    Constraints: minLength: 0, maxLength: 1048576

  * `:headers` - **optional** - `map() | nil`
    Additional HTTP headers sent to the MCP server.

  * `:server_url` - **required** - `String.t()`
    The URL of the MCP server.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:http`
    The type of the object. Always `http`.
    Allowed values: `"http"`
    Default: `"http"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          authorization: String.t() | nil,
          headers: map() | nil,
          server_url: String.t(),
          type: :http
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:authorization) => String.t() | nil,
              optional(:headers) => map() | nil,
              required(:server_url) => String.t(),
              required(:type) => :http | String.t()
            }
  defstruct [:authorization, :headers, :server_url, :type]
end
