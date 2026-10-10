defmodule ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserOriginAccessParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalResponseParamBrowserOriginAccessParam.

  ## Fields

  * `:decision` - **required** - `ExOpenAI.Components.BrowserOriginAccessDecisionParam.t()`
    Whether to allow, deny, or cancel the requested origin access.

  * `:type` - **required** - `:browser_origin_access`
    Allowed values: `"browser_origin_access"`
    Default: `"browser_origin_access"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          decision: ExOpenAI.Components.BrowserOriginAccessDecisionParam.t(),
          type: :browser_origin_access
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:decision) => ExOpenAI.Components.BrowserOriginAccessDecisionParam.input(),
              required(:type) => :browser_origin_access | String.t()
            }
  defstruct [:decision, :type]
end
