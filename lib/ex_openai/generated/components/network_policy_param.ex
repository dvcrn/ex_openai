defmodule ExOpenAI.Components.NetworkPolicyParam do
  use ExOpenAI.Jason

  @moduledoc """
  Network access for an OpenAI-hosted environment.

  ## Fields

  * `:access` - **required** - `ExOpenAI.Components.NetworkAccessParam.t()`
    The environment's network access mode.

  * `:allowed_domains` - **optional** - `list(String.t()) | nil`
    Domains the environment may access when network access is restricted.
    Constraints: minItems: 0, maxItems: 16384

  * `:blocked_domains` - **optional** - `list(String.t()) | nil`
    Domains blocked for both executor and browser when access is restricted. A nonempty list requires `access: restricted` and cannot be combined with nonempty `allowed_domains`. Wildcard domains are not supported.
    Constraints: minItems: 0, maxItems: 100
  """
  @type t() :: %{
          __struct__: __MODULE__,
          access: ExOpenAI.Components.NetworkAccessParam.t(),
          allowed_domains: list(String.t()) | nil,
          blocked_domains: list(String.t()) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:access) => ExOpenAI.Components.NetworkAccessParam.input(),
              optional(:allowed_domains) => list(String.t()) | nil,
              optional(:blocked_domains) => list(String.t()) | nil
            }
  defstruct [:access, :allowed_domains, :blocked_domains]
end
