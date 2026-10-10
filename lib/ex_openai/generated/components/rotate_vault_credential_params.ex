defmodule ExOpenAI.Components.RotateVaultCredentialParams do
  use ExOpenAI.Jason

  @moduledoc """
  Metadata, secret, expiry, and OAuth refresh scope updates for an existing vault credential. Supply at least one of `auth` or `metadata`.

  ## Fields

  * `:auth` - **optional** - `ExOpenAI.Components.RotateVaultCredentialAuthParam.t()`
    Replacement values for the credential's existing authentication method.

  * `:metadata` - **optional** - `map()`
    Replaces all metadata. Omit to preserve it, or pass {} to clear it. Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          auth: ExOpenAI.Components.RotateVaultCredentialAuthParam.t() | nil,
          metadata: map() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:auth) => ExOpenAI.Components.RotateVaultCredentialAuthParam.input(),
              optional(:metadata) => map()
            }
  defstruct [:auth, :metadata]
end
