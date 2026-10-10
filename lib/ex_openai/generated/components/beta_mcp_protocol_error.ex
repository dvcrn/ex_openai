defmodule ExOpenAI.Components.BetaMCPProtocolError do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaMCPProtocolError.

  ## Fields

  * `:code` - **required** - `integer()`

  * `:message` - **required** - `String.t()`

  * `:type` - **required** - `:mcp_protocol_error`
    Allowed values: `"mcp_protocol_error"`
    Default: `"mcp_protocol_error"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: integer(),
          message: String.t(),
          type: :mcp_protocol_error
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => integer(),
              required(:message) => String.t(),
              required(:type) => :mcp_protocol_error | String.t()
            }
  defstruct [:code, :message, :type]
end
