defmodule ExOpenAI.Components.LiveMCPToolChoiceParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveMCPToolChoiceParam.

  ## Fields

  * `:name` - **optional** - `String.t() | nil`

  * `:server_label` - **required** - `String.t()`
    The label of the MCP server to call.

  * `:type` - **required** - `:mcp`
    The tool to call. Always `mcp`.
    Allowed values: `"mcp"`
    Default: `"mcp"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          name: (String.t() | nil) | nil,
          server_label: String.t(),
          type: :mcp
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:name) => String.t() | nil,
              required(:server_label) => String.t(),
              required(:type) => :mcp | String.t()
            }
  defstruct [:name, :server_label, :type]
end
