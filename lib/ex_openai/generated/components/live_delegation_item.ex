defmodule ExOpenAI.Components.LiveDelegationItem do
  use ExOpenAI.Jason

  @moduledoc """
  Metadata for work delegated by the Live model. Client delegations are handled by your application; Responses delegations run on the configured backend.

  ## Fields

  * `:id` - **required** - `String.t()`
    The unique ID of the delegation. Use this as delegation_id when replying to client-owned work or correlating Responses events.

  * `:response_id` - **optional** - `String.t()`
    The ID of the Responses API response associated with a Responses delegation. Omitted for client delegations.

  * `:target` - **required** - `:client | :responses`
    Where the Live model delegated the work: `client` for your application, or `responses` for the configured Responses backend.

  * `:type` - **required** - `:delegation`
    The object type, always `delegation`.
    Allowed values: `"delegation"`
    Default: `"delegation"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          id: String.t(),
          response_id: String.t() | nil,
          target: :client | :responses,
          type: :delegation
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:id) => String.t(),
              optional(:response_id) => String.t(),
              required(:target) => (:client | String.t()) | :responses | String.t(),
              required(:type) => :delegation | String.t()
            }
  defstruct [:id, :response_id, :target, :type]
end
