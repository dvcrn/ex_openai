defmodule :"Elixir.ExOpenAI.Components.Error-2" do
  use ExOpenAI.Jason

  @moduledoc """
  An error that occurred while generating the response.

  ## Fields

  * `:code` - **required** - `String.t()`
    A machine-readable error code that was returned.

  * `:headers` - **optional** - `map()`
    The Retry-After and Retry-After-Ms headers returned with the original error, if any.

  * `:message` - **required** - `String.t()`
    A human-readable description of the error that was returned.

  * `:misalignment` - **optional** - `ExOpenAI.Components.MisalignmentErrorDetailsResource.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          code: String.t(),
          headers: map() | nil,
          message: String.t(),
          misalignment: ExOpenAI.Components.MisalignmentErrorDetailsResource.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:code) => String.t(),
              optional(:headers) => map(),
              required(:message) => String.t(),
              optional(:misalignment) =>
                ExOpenAI.Components.MisalignmentErrorDetailsResource.input()
            }
  defstruct [:code, :headers, :message, :misalignment]
end
