defmodule ExOpenAI.Components.BetaResponseShellCallCommandDeltaStreamingEvent do
  use ExOpenAI.Jason

  @moduledoc """
  A streaming event that indicated a shell command was incrementally updated.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t()`
    The agent that owns this multi-agent streaming event.

  * `:command_index` - **required** - `integer()`
    The index of the shell command that was updated.

  * `:delta` - **required** - `String.t()`
    The shell command delta that was appended.

  * `:obfuscation` - **optional** - `String.t()`
    An obfuscation string that was added to pad the event payload.

  * `:output_index` - **required** - `integer()`
    The index of the output item that was updated.

  * `:sequence_number` - **required** - `integer()`
    The sequence number of the event that was emitted.

  * `:type` - **required** - `:"response.shell_call_command.delta"`
    The type of the event, always `response.shell_call_command.delta`.
    Allowed values: `"response.shell_call_command.delta"`
    Default: `"response.shell_call_command.delta"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.BetaAgentTag.t() | nil,
          command_index: integer(),
          delta: String.t(),
          obfuscation: String.t() | nil,
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.shell_call_command.delta"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input(),
              required(:command_index) => integer(),
              required(:delta) => String.t(),
              optional(:obfuscation) => String.t(),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.shell_call_command.delta" | String.t()
            }
  defstruct [:agent, :command_index, :delta, :obfuscation, :output_index, :sequence_number, :type]
end
