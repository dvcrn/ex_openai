defmodule ExOpenAI.Components.BetaResponseShellCallOutputContentDoneStreamingEvent do
  use ExOpenAI.Jason

  @moduledoc """
  A streaming event that indicated shell call output was completed.

  ## Fields

  * `:agent` - **optional** - `ExOpenAI.Components.BetaAgentTag.t()`
    The agent that owns this multi-agent streaming event.

  * `:command_index` - **required** - `integer()`
    The index of the shell command that produced output.

  * `:item_id` - **required** - `String.t()`
    The ID of the output item that was updated.

  * `:output` - **required** - `list(ExOpenAI.Components.BetaFunctionShellCallOutputContent.t())`
    The output contents emitted for the shell command.

  * `:output_index` - **required** - `integer()`
    The index of the output item that was updated.

  * `:sequence_number` - **required** - `integer()`
    The sequence number of the event that was emitted.

  * `:type` - **required** - `:"response.shell_call_output_content.done"`
    The type of the event, always `response.shell_call_output_content.done`.
    Allowed values: `"response.shell_call_output_content.done"`
    Default: `"response.shell_call_output_content.done"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          agent: ExOpenAI.Components.BetaAgentTag.t() | nil,
          command_index: integer(),
          item_id: String.t(),
          output: list(ExOpenAI.Components.BetaFunctionShellCallOutputContent.t()),
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.shell_call_output_content.done"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input(),
              required(:command_index) => integer(),
              required(:item_id) => String.t(),
              required(:output) =>
                list(ExOpenAI.Components.BetaFunctionShellCallOutputContent.input()),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.shell_call_output_content.done" | String.t()
            }
  defstruct [:agent, :command_index, :item_id, :output, :output_index, :sequence_number, :type]
end
