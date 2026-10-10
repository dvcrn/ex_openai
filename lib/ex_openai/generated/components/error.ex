defmodule ExOpenAI.Components.Error do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema Error.

  ## Fields

  * `:code` - **required** - `String.t() | nil`

  * `:message` - **required** - `String.t()`

  * `:misalignment` - **optional** - `ExOpenAI.Components.MisalignmentErrorDetailsResource.t()`

  * `:param` - **required** - `String.t() | nil`

  * `:type` - **required** - `String.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: String.t() | nil,
          message: String.t(),
          misalignment: ExOpenAI.Components.MisalignmentErrorDetailsResource.t() | nil,
          param: String.t() | nil,
          type: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => String.t() | nil,
              required(:message) => String.t(),
              optional(:misalignment) =>
                ExOpenAI.Components.MisalignmentErrorDetailsResource.input(),
              required(:param) => String.t() | nil,
              required(:type) => String.t()
            }
  defstruct [:code, :message, :misalignment, :param, :type]
end
