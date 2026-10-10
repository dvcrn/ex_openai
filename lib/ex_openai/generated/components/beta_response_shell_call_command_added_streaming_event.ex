defmodule ExOpenAI.Components.BetaResponseShellCallCommandAddedStreamingEvent do
  use ExOpenAI.Jason

  @moduledoc """
  A streaming event that indicated a shell command was added to a tool call.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t()`
    The agent that owns this multi-agent streaming event.

  * `:command` - **required** - `String.t()`
    The shell command that was added.

  * `:command_index` - **required** - `integer()`
    The index of the shell command that was added.

  * `:output_index` - **required** - `integer()`
    The index of the output item that was updated.

  * `:sequence_number` - **required** - `integer()`
    The sequence number of the event that was emitted.

  * `:type` - **required** - `:"response.shell_call_command.added"`
    The type of the event, always `response.shell_call_command.added`.
    Allowed values: `"response.shell_call_command.added"`
    Default: `"response.shell_call_command.added"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.BetaAgentTag.t() | nil,
          command: String.t(),
          command_index: integer(),
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.shell_call_command.added"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input(),
              required(:command) => String.t(),
              required(:command_index) => integer(),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.shell_call_command.added" | String.t()
            }
  defstruct [:agent, :command, :command_index, :output_index, :sequence_number, :type]
end
