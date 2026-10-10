defmodule ExOpenAI.Components.BetaErrorPayload do
  use ExOpenAI.Jason

  @moduledoc """
  An error payload that was emitted for a streaming error event.

  ## Fields

  * `:code` - **required** - `String.t() | nil`

  * `:headers` - **optional** - `map()`
    The response headers that were emitted with the error, if any.

  * `:message` - **required** - `String.t()`
    The human-readable error message that was emitted.

  * `:misalignment` - **optional** - `ExOpenAI.Components.BetaMisalignmentErrorDetailsResource.t()`

  * `:param` - **required** - `String.t() | nil`

  * `:type` - **required** - `String.t()`
    The error type that was emitted.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: String.t() | nil,
          headers: map() | nil,
          message: String.t(),
          misalignment: ExOpenAI.Components.BetaMisalignmentErrorDetailsResource.t() | nil,
          param: String.t() | nil,
          type: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => String.t() | nil,
              optional(:headers) => map(),
              required(:message) => String.t(),
              optional(:misalignment) =>
                ExOpenAI.Components.BetaMisalignmentErrorDetailsResource.input(),
              required(:param) => String.t() | nil,
              required(:type) => String.t()
            }
  defstruct [:code, :headers, :message, :misalignment, :param, :type]
end
