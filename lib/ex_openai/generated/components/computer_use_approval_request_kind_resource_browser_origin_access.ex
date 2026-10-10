defmodule ExOpenAI.Components.ComputerUseApprovalRequestKindResourceBrowserOriginAccess do
  use ExOpenAI.Jason

  @moduledoc """
  A browser origin awaiting the application's approval decision.

  ## Fields

  * `:origin` - **required** - `String.t()`
    The origin the browser needs permission to access.
    Constraints: minLength: 0

  * `:reason` - **required** - `String.t() | nil`
    The browser's explanation for this request, or null when unavailable.
    Constraints: minLength: 0

  * `:type` - **required** - `:browser_origin_access`
    The type of the object. Always `browser_origin_access`.
    Allowed values: `"browser_origin_access"`
    Default: `"browser_origin_access"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          origin: String.t(),
          reason: String.t() | nil,
          type: :browser_origin_access
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:origin) => String.t(),
              required(:reason) => String.t() | nil,
              required(:type) => :browser_origin_access | String.t()
            }
  defstruct [:origin, :reason, :type]
end
