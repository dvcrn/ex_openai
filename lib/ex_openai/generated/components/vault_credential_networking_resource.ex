defmodule ExOpenAI.Components.VaultCredentialNetworkingResource do
  @moduledoc """
  Destination permissions for an environment-variable credential. These do not grant network access to the environment.

  ## Type

  `ExOpenAI.Components.VaultCredentialNetworkingResourceUnrestricted.t() | ExOpenAI.Components.VaultCredentialNetworkingResourceLimited.t()`
  """
  @type t() ::
          ExOpenAI.Components.VaultCredentialNetworkingResourceUnrestricted.t()
          | ExOpenAI.Components.VaultCredentialNetworkingResourceLimited.t()
  @type input() ::
          ExOpenAI.Components.VaultCredentialNetworkingResourceUnrestricted.input()
          | ExOpenAI.Components.VaultCredentialNetworkingResourceLimited.input()
end
