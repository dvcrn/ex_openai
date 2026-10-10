defmodule ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserAuthenticationSubmitParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalResponseParamBrowserAuthenticationSubmitParam.

  ## Fields

  * `:action` - **required** - `:submit`
    Allowed values: `"submit"`
    Default: `"submit"`

  * `:fields` - **required** - `list(ExOpenAI.Components.BrowserAuthenticationFieldValueParam.t())`
    Values for up to six active fields in the required action. The submitted field-value mapping and selected option must fit within 120 KiB of JSON.
    Constraints: minItems: 0, maxItems: 6

  * `:selected_option` - **optional** - `String.t() | nil`
    The chosen method. Required when the required action contains options.
    Constraints: minLength: 0, maxLength: 1048576

  * `:type` - **required** - `:browser_authentication`
    Allowed values: `"browser_authentication"`
    Default: `"browser_authentication"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          action: :submit,
          fields: list(ExOpenAI.Components.BrowserAuthenticationFieldValueParam.t()),
          selected_option: String.t() | nil,
          type: :browser_authentication
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:action) => :submit | String.t(),
              required(:fields) =>
                list(ExOpenAI.Components.BrowserAuthenticationFieldValueParam.input()),
              optional(:selected_option) => String.t() | nil,
              required(:type) => :browser_authentication | String.t()
            }
  defstruct [:action, :fields, :selected_option, :type]
end
