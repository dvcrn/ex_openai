defmodule ExOpenAI.Components.PersistedAgentToolConfigParamComputerUse do
  use ExOpenAI.Jason

  @moduledoc """
  Browser use in an OpenAI-hosted session.

  ## Fields

  * `:include_screenshots` - **optional** - `boolean()`
    Whether computer tool outputs include screenshots. Defaults to `false`.
    Default: `false`

  * `:type` - **required** - `:computer_use`
    The type of the object. Always `computer_use`.
    Allowed values: `"computer_use"`
    Default: `"computer_use"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          include_screenshots: boolean() | nil,
          type: :computer_use
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:include_screenshots) => boolean(),
              required(:type) => :computer_use | String.t()
            }
  defstruct [:include_screenshots, :type]
end
