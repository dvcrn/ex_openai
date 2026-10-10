defmodule ExOpenAI.Components.VaultCredentialNetworkingParam do
  @moduledoc """
  Destination permissions for an environment-variable credential. These do not grant network access to the environment.

  ## Type

  `ExOpenAI.Components.VaultCredentialNetworkingParamUnrestricted.t() | ExOpenAI.Components.VaultCredentialNetworkingParamLimited.t()`
  """
  @type t() ::
          ExOpenAI.Components.VaultCredentialNetworkingParamUnrestricted.t()
          | ExOpenAI.Components.VaultCredentialNetworkingParamLimited.t()
  @type input() ::
          ExOpenAI.Components.VaultCredentialNetworkingParamUnrestricted.input()
          | ExOpenAI.Components.VaultCredentialNetworkingParamLimited.input()
end
