defmodule ExOpenAI.Components.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult do
  use ExOpenAI.Jason

  @moduledoc """
  Responds to a pending Computer Use approval request.

  ## Fields

  * `:request_id` - **required** - `String.t()`
    The registered request ID from the required action.
    Constraints: minLength: 0, maxLength: 1048576

  * `:response` - **required** - `ExOpenAI.Components.ComputerUseApprovalResponseParam.t()`
    The response for this request type.

  * `:type` - **required** - `:"agent.session.input.computer_use_approval_request_result"`
    The type of the object. Always `agent.session.input.computer_use_approval_request_result`.
    Allowed values: `"agent.session.input.computer_use_approval_request_result"`
    Default: `"agent.session.input.computer_use_approval_request_result"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          request_id: String.t(),
          response: ExOpenAI.Components.ComputerUseApprovalResponseParam.t(),
          type: :"agent.session.input.computer_use_approval_request_result"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:request_id) => String.t(),
              required(:response) => ExOpenAI.Components.ComputerUseApprovalResponseParam.input(),
              required(:type) =>
                :"agent.session.input.computer_use_approval_request_result" | String.t()
            }
  defstruct [:request_id, :response, :type]
end
