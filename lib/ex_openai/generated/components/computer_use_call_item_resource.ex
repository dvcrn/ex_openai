defmodule ExOpenAI.Components.ComputerUseCallItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  One execution of the platform-provided computer-use capability.

  ## Fields

  * `:id` - **required** - `String.t()`
    The ID of the activity item.
    Constraints: minLength: 0

  * `:output` - **required** - `ExOpenAI.Components.ComputerScreenshotResource.t() | nil`
    The last screenshot emitted by the model. Null when screenshot inclusion is disabled or the call emitted no screenshot.

  * `:status` - **required** - `ExOpenAI.Components.FunctionCallStatusResource.t()`
    The execution status of the activity.

  * `:title` - **required** - `String.t() | nil`
    A model-generated description of the activity, when available.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:computer_use_call`
    The item type. Always `computer_use_call`.
    Allowed values: `"computer_use_call"`
    Default: `"computer_use_call"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          output: ExOpenAI.Components.ComputerScreenshotResource.t() | nil,
          status: ExOpenAI.Components.FunctionCallStatusResource.t(),
          title: String.t() | nil,
          turn_id: String.t(),
          type: :computer_use_call
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:output) => ExOpenAI.Components.ComputerScreenshotResource.input() | nil,
              required(:status) => ExOpenAI.Components.FunctionCallStatusResource.input(),
              required(:title) => String.t() | nil,
              required(:turn_id) => String.t(),
              required(:type) => :computer_use_call | String.t()
            }
  defstruct [:id, :output, :status, :title, :turn_id, :type]
end
