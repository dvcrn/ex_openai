defmodule ExOpenAI.Components.ComputerScreenshotResource do
  use ExOpenAI.Jason

  @moduledoc """
  A browser screenshot emitted by the model during computer use.

  ## Fields

  * `:image_url` - **required** - `String.t()`
    The complete JPEG image as a base64 data URL.
    Constraints: minLength: 0

  * `:type` - **required** - `:computer_screenshot`
    The content type. Always `computer_screenshot`.
    Allowed values: `"computer_screenshot"`
    Default: `"computer_screenshot"`
  """
  @type t() :: %{__struct__: __MODULE__, image_url: String.t(), type: :computer_screenshot}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:image_url) => String.t(),
              required(:type) => :computer_screenshot | String.t()
            }
  defstruct [:image_url, :type]
end
