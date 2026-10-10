defmodule ExOpenAI.Components.BrowserAuthenticationRequestItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A credential-free history record of the emitted login request.

  ## Fields

  * `:id` - **required** - `String.t()`
    The stable history item ID.
    Constraints: minLength: 0

  * `:request` - **required** - `ExOpenAI.Components.BrowserAuthenticationHistoryRequestKindResource.t()`

  * `:request_id` - **required** - `String.t()`
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t()`
    Constraints: minLength: 0

  * `:type` - **required** - `:computer_use_approval_request`
    The item type. Always computer_use_approval_request.
    Allowed values: `"computer_use_approval_request"`
    Default: `"computer_use_approval_request"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          request: ExOpenAI.Components.BrowserAuthenticationHistoryRequestKindResource.t(),
          request_id: String.t(),
          turn_id: String.t(),
          type: :computer_use_approval_request
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:request) =>
                ExOpenAI.Components.BrowserAuthenticationHistoryRequestKindResource.input(),
              required(:request_id) => String.t(),
              required(:turn_id) => String.t(),
              required(:type) => :computer_use_approval_request | String.t()
            }
  defstruct [:id, :request, :request_id, :turn_id, :type]
end
