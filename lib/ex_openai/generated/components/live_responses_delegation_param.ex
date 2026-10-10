defmodule ExOpenAI.Components.LiveResponsesDelegationParam do
  use ExOpenAI.Jason

  @moduledoc """
  Delegate tasks to a Responses model managed by the Live session.

  ## Fields

  * `:responses` - **required** - `ExOpenAI.Components.LiveResponsesDelegationSettingsInputParam.t()`
    Backend model, prompt, and tools used when the Live session delegates a task to Responses.

  * `:type` - **required** - `:responses`
    The delegation owner. Always `responses` for tasks handled by the Responses API.
    Allowed values: `"responses"`
    Default: `"responses"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          responses: ExOpenAI.Components.LiveResponsesDelegationSettingsInputParam.t(),
          type: :responses
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:responses) =>
                ExOpenAI.Components.LiveResponsesDelegationSettingsInputParam.input(),
              required(:type) => :responses | String.t()
            }
  defstruct [:responses, :type]
end
