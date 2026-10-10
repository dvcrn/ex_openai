defmodule ExOpenAI.Components.VaultCredentialNetworkingResourceLimited do
  use ExOpenAI.Jason

  @moduledoc """
  Allows substitution only for the listed hosts. The environment network policy must also allow these hosts.

  ## Fields

  * `:allowed_hosts` - **required** - `list(String.t())`
    The 1 to 16 distinct allowed hostnames or IPv4 addresses, normalized to lowercase. Entries contain no scheme, path, port, or wildcard. IPv6 addresses are not supported.
    Constraints: minItems: 1, maxItems: 16

  * `:type` - **required** - `:limited`
    The type of the object. Always `limited`.
    Allowed values: `"limited"`
    Default: `"limited"`
  """
  @type t() :: %{__struct__: __MODULE__, allowed_hosts: list(String.t()), type: :limited}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:allowed_hosts) => list(String.t()),
              required(:type) => :limited | String.t()
            }
  defstruct [:allowed_hosts, :type]
end
