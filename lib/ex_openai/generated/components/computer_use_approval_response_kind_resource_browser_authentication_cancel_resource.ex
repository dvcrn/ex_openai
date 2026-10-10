defmodule ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.

  ## Fields

  * `:action` - **required** - `:cancel`
    Allowed values: `"cancel"`
    Default: `"cancel"`

  * `:type` - **required** - `:browser_authentication`
    Allowed values: `"browser_authentication"`
    Default: `"browser_authentication"`
  """
  @type t() :: %{__struct__: __MODULE__, action: :cancel, type: :browser_authentication}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:action) => :cancel | String.t(),
              required(:type) => :browser_authentication | String.t()
            }
  defstruct [:action, :type]
end
