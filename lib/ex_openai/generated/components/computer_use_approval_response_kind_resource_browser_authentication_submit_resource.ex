defmodule ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.

  ## Fields

  * `:action` - **required** - `:submit`
    Allowed values: `"submit"`
    Default: `"submit"`

  * `:selected_option` - **required** - `String.t() | nil`
    The chosen sign-in method, or null when no options were offered.
    Constraints: minLength: 0

  * `:type` - **required** - `:browser_authentication`
    Allowed values: `"browser_authentication"`
    Default: `"browser_authentication"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          action: :submit,
          selected_option: String.t() | nil,
          type: :browser_authentication
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:action) => :submit | String.t(),
              required(:selected_option) => String.t() | nil,
              required(:type) => :browser_authentication | String.t()
            }
  defstruct [:action, :selected_option, :type]
end
