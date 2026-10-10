defmodule ExOpenAI.Components.ComputerUseApprovalRequestResultItemResource do
  use ExOpenAI.Jason

  @moduledoc """
  A credential-free record of an admitted response, not proof of completion.

  ## Fields

  * `:id` - **required** - `String.t()`
    The stable history item ID.
    Constraints: minLength: 0

  * `:request_id` - **required** - `String.t()`
    The registered request answered by this item.
    Constraints: minLength: 0

  * `:response` - **required** - `ExOpenAI.Components.ComputerUseApprovalResponseKindResource.t()`
    The admitted response, without submitted credential values.

  * `:turn_id` - **required** - `String.t()`
    The ID of the turn that contains this item.
    Constraints: minLength: 0

  * `:type` - **required** - `:computer_use_approval_request_result`
    Allowed values: `"computer_use_approval_request_result"`
    Default: `"computer_use_approval_request_result"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          request_id: String.t(),
          response: ExOpenAI.Components.ComputerUseApprovalResponseKindResource.t(),
          turn_id: String.t(),
          type: :computer_use_approval_request_result
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              required(:request_id) => String.t(),
              required(:response) =>
                ExOpenAI.Components.ComputerUseApprovalResponseKindResource.input(),
              required(:turn_id) => String.t(),
              required(:type) => :computer_use_approval_request_result | String.t()
            }
  defstruct [:id, :request_id, :response, :turn_id, :type]
end
