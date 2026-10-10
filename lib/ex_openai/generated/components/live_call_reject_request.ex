defmodule ExOpenAI.Components.LiveCallRejectRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters used to reject an incoming Live SIP call.

  ## Fields

  * `:status_code` - **required** - `integer()`
    SIP rejection status sent to the caller. This field is required.
    Constraints: minimum: 300, maximum: 699
  """
  @type t() :: %{__struct__: __MODULE__, status_code: integer()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:status_code) => integer()}
  defstruct [:status_code]
end
