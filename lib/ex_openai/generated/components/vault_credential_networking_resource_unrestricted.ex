defmodule ExOpenAI.Components.VaultCredentialNetworkingResourceUnrestricted do
  use ExOpenAI.Jason

  @moduledoc """
  Allows substitution for destinations permitted by the environment network policy. Requires `environment.network.access` to be `restricted`, with explicit `allowed_domains`.

  ## Fields

  * `:type` - **required** - `:unrestricted`
    The type of the object. Always `unrestricted`.
    Allowed values: `"unrestricted"`
    Default: `"unrestricted"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :unrestricted}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :unrestricted | String.t()}
  defstruct [:type]
end
