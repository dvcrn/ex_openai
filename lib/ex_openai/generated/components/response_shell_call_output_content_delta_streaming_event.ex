defmodule ExOpenAI.Components.ResponseShellCallOutputContentDeltaStreamingEvent do
  use ExOpenAI.Jason

  @moduledoc """
  A streaming event that indicated shell call output was incrementally added.

  ## Fields

  * `:command_index` - **required** - `integer()`
    The index of the shell command that produced output.

  * `:delta` - **required** - `ExOpenAI.Components.ShellCallOutputDelta.t()`
    The stdout/stderr delta that was emitted.

  * `:item_id` - **required** - `String.t()`
    The ID of the output item that was updated.

  * `:output_index` - **required** - `integer()`
    The index of the output item that was updated.

  * `:sequence_number` - **required** - `integer()`
    The sequence number of the event that was emitted.

  * `:type` - **required** - `:"response.shell_call_output_content.delta"`
    The type of the event, always `response.shell_call_output_content.delta`.
    Allowed values: `"response.shell_call_output_content.delta"`
    Default: `"response.shell_call_output_content.delta"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          command_index: integer(),
          delta: ExOpenAI.Components.ShellCallOutputDelta.t(),
          item_id: String.t(),
          output_index: integer(),
          sequence_number: integer(),
          type: :"response.shell_call_output_content.delta"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:command_index) => integer(),
              required(:delta) => ExOpenAI.Components.ShellCallOutputDelta.input(),
              required(:item_id) => String.t(),
              required(:output_index) => integer(),
              required(:sequence_number) => integer(),
              required(:type) => :"response.shell_call_output_content.delta" | String.t()
            }
  defstruct [:command_index, :delta, :item_id, :output_index, :sequence_number, :type]
end
