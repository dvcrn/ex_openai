defmodule ExOpenAI.Components.SessionRequiredActionResourceComputerUseApprovalRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Respond to a computer-use request.

  ## Fields

  * `:request` - **required** - `ExOpenAI.Components.ComputerUseApprovalRequestKindResource.t()`
    The information needed to render the request.

  * `:request_id` - **required** - `String.t()`
    The registered request ID to echo when responding.
    Constraints: minLength: 0

  * `:turn_id` - **required** - `String.t()`
    The turn that requested approval.
    Constraints: minLength: 0

  * `:type` - **required** - `:computer_use_approval_request`
    The type of the object. Always `computer_use_approval_request`.
    Allowed values: `"computer_use_approval_request"`
    Default: `"computer_use_approval_request"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          request: ExOpenAI.Components.ComputerUseApprovalRequestKindResource.t(),
          request_id: String.t(),
          turn_id: String.t(),
          type: :computer_use_approval_request
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:request) =>
                ExOpenAI.Components.ComputerUseApprovalRequestKindResource.input(),
              required(:request_id) => String.t(),
              required(:turn_id) => String.t(),
              required(:type) => :computer_use_approval_request | String.t()
            }
  defstruct [:request, :request_id, :turn_id, :type]
end
