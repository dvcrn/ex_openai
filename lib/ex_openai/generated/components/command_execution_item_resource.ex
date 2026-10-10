defmodule ExOpenAI.Components.CommandExecutionItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A command execution produced by the agent.

  ## Fields

  * `:command` - **required** - `String.t()`
    The command that was executed.
    Constraints: minLength: 0

  * `:cwd` - **required** - `String.t() | nil`
    The working directory used to execute the command.
    Constraints: minLength: 0

  * `:duration_ms` - **required** - `integer() | nil`
    The command duration in milliseconds.
    Format: `int64`

  * `:exit_code` - **required** - `integer() | nil`
    The process exit code, if the command completed.
    Format: `int64`

  * `:id` - **required** - `String.t()`
    The ID of the command execution item.
    Constraints: minLength: 0

  * `:output` - **required** - `String.t() | nil`
    The command output, if available.
    Constraints: minLength: 0

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The status of the command execution.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:command_execution`
    The item type. Always `command_execution`.
    Allowed values: `"command_execution"`
    Default: `"command_execution"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          command: String.t(),
          cwd: String.t() | nil,
          duration_ms: integer() | nil,
          exit_code: integer() | nil,
          id: String.t(),
          output: String.t() | nil,
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          turn_id: String.t(),
          type: :command_execution
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:command) => String.t(),
              required(:cwd) => String.t() | nil,
              required(:duration_ms) => integer() | nil,
              required(:exit_code) => integer() | nil,
              required(:id) => String.t(),
              required(:output) => String.t() | nil,
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :command_execution | String.t()
            }
  defstruct [:command, :cwd, :duration_ms, :exit_code, :id, :output, :status, :turn_id, :type]
end
