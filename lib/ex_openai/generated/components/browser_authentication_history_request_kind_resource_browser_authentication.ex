defmodule ExOpenAI.Components.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication do
  use ExOpenAI.Jason

  @moduledoc """
  A registered form awaiting the application's response.

  ## Fields

  * `:credential_origin` - **required** - `String.t() | nil`
    The registered form or frame origin where values will be entered.
    Constraints: minLength: 0

  * `:fields` - **required** - `list(ExOpenAI.Components.BrowserAuthenticationFieldResource.t())`
    Controls to render. All submitted values are sensitive.
    Constraints: minItems: 0, maxItems: 2000

  * `:options` - **required** - `list(ExOpenAI.Components.BrowserAuthenticationOptionResource.t())`
    Sign-in methods. Empty for a plain form.
    Constraints: minItems: 0, maxItems: 2000

  * `:reason` - **required** - `String.t() | nil`
    Why the agent needs the user to sign in.
    Constraints: minLength: 0

  * `:type` - **required** - `:browser_authentication`
    The type of the object. Always `browser_authentication`.
    Allowed values: `"browser_authentication"`
    Default: `"browser_authentication"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          credential_origin: String.t() | nil,
          fields: list(ExOpenAI.Components.BrowserAuthenticationFieldResource.t()),
          options: list(ExOpenAI.Components.BrowserAuthenticationOptionResource.t()),
          reason: String.t() | nil,
          type: :browser_authentication
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:credential_origin) => String.t() | nil,
              required(:fields) =>
                list(ExOpenAI.Components.BrowserAuthenticationFieldResource.input()),
              required(:options) =>
                list(ExOpenAI.Components.BrowserAuthenticationOptionResource.input()),
              required(:reason) => String.t() | nil,
              required(:type) => :browser_authentication | String.t()
            }
  defstruct [:credential_origin, :fields, :options, :reason, :type]
end
