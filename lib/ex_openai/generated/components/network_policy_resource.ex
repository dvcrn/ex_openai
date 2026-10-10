defmodule ExOpenAI.Components.NetworkPolicyResource do
  use ExOpenAI.Jason

  @moduledoc """
  Network access for an OpenAI-hosted environment.

  ## Fields

  * `:access` - **required** - `ExOpenAI.Components.NetworkAccessResource.t()`
    The environment's network access mode.

  * `:allowed_domains` - **required** - `list(String.t())`
    Domains the environment may access when network access is restricted.
    Constraints: minItems: 0, maxItems: 2000
  """
  @type t() :: %{
          __struct__: __MODULE__,
          access: ExOpenAI.Components.NetworkAccessResource.t(),
          allowed_domains: list(String.t())
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:access) => ExOpenAI.Components.NetworkAccessResource.input(),
              required(:allowed_domains) => list(String.t())
            }
  defstruct [:access, :allowed_domains]
end
