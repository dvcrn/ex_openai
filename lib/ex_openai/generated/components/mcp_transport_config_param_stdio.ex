defmodule ExOpenAI.Components.McpTransportConfigParamStdio do
  use ExOpenAI.Jason

  @moduledoc """
  Starts an MCP server as a local process.

  ## Fields

  * `:args` - **optional** - `list(String.t()) | nil`
    Arguments passed to the MCP server command.
    Constraints: minItems: 0, maxItems: 16384

  * `:command` - **required** - `String.t()`
    The command used to start the MCP server.
    Constraints: minLength: 0, maxLength: 1048576

  * `:cwd` - **required** - `String.t()`
    The working directory used to start the MCP server.
    Constraints: minLength: 0, maxLength: 1048576

  * `:env` - **optional** - `map() | nil`
    Environment variables set for the MCP server process.

  * `:env_vars` - **optional** - `list(String.t()) | nil`
    Environment variable names to inherit from the selected execution environment.
    Constraints: minItems: 0, maxItems: 16384

  * `:type` - **required** - `:stdio`
    The type of the object. Always `stdio`.
    Allowed values: `"stdio"`
    Default: `"stdio"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          args: list(String.t()) | nil,
          command: String.t(),
          cwd: String.t(),
          env: map() | nil,
          env_vars: list(String.t()) | nil,
          type: :stdio
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:args) => list(String.t()) | nil,
              required(:command) => String.t(),
              required(:cwd) => String.t(),
              optional(:env) => map() | nil,
              optional(:env_vars) => list(String.t()) | nil,
              required(:type) => :stdio | String.t()
            }
  defstruct [:args, :command, :cwd, :env, :env_vars, :type]
end
