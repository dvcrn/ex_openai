defmodule ExOpenAI.Components.LiveResponsesDelegationUpdateParam do
  use ExOpenAI.Jason

  @moduledoc """
  Update the Responses backend for an existing Live session without changing delegation ownership.

  ## Fields

  * `:responses` - **optional** - `ExOpenAI.Components.LiveResponsesDelegationSettingsUpdateInputParam.t()`
    Responses backend settings to update. Omitted settings keep their existing values.

  * `:type` - **required** - `:responses`
    The delegation owner. Always `responses` for tasks handled by the Responses API.
    Allowed values: `"responses"`
    Default: `"responses"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          responses:
            ExOpenAI.Components.LiveResponsesDelegationSettingsUpdateInputParam.t() | nil,
          type: :responses
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:responses) =>
                ExOpenAI.Components.LiveResponsesDelegationSettingsUpdateInputParam.input(),
              required(:type) => :responses | String.t()
            }
  defstruct [:responses, :type]
end
