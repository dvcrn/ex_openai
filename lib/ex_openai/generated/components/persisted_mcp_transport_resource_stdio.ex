defmodule ExOpenAI.Components.PersistedMcpTransportResourceStdio do
  use ExOpenAI.Jason

  @moduledoc """
  Starts an MCP server as a local process.

  ## Fields

  * `:args` - **required** - `list(String.t())`
    Arguments passed to the MCP server command.
    Constraints: minItems: 0, maxItems: 2000

  * `:command` - **required** - `String.t()`
    The command used to start the MCP server.
    Constraints: minLength: 0

  * `:cwd` - **required** - `String.t()`
    The working directory used to start the MCP server.
    Constraints: minLength: 0

  * `:env_vars` - **required** - `list(String.t())`
    Environment variable names inherited from the execution environment.
    Constraints: minItems: 0, maxItems: 2000

  * `:type` - **required** - `:stdio`
    The type of the object. Always `stdio`.
    Allowed values: `"stdio"`
    Default: `"stdio"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          args: list(String.t()),
          command: String.t(),
          cwd: String.t(),
          env_vars: list(String.t()),
          type: :stdio
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:args) => list(String.t()),
              required(:command) => String.t(),
              required(:cwd) => String.t(),
              required(:env_vars) => list(String.t()),
              required(:type) => :stdio | String.t()
            }
  defstruct [:args, :command, :cwd, :env_vars, :type]
end
