defmodule ExOpenAI.Components.PersistedMcpTransportResourceHttp do
  use ExOpenAI.Jason

  @moduledoc """
  Connects to an MCP server over HTTP.

  ## Fields

  * `:headers` - **required** - `map()`
    Non-secret HTTP headers sent to the MCP server.

  * `:server_url` - **required** - `String.t()`
    The URL of the MCP server.
    Constraints: minLength: 0

  * `:type` - **required** - `:http`
    The type of the object. Always `http`.
    Allowed values: `"http"`
    Default: `"http"`
  """
  @type t() :: %{__struct__: __MODULE__, headers: map(), server_url: String.t(), type: :http}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:headers) => map(),
              required(:server_url) => String.t(),
              required(:type) => :http | String.t()
            }
  defstruct [:headers, :server_url, :type]
end
