defmodule ExOpenAI.Components.RotateVaultCredentialAuthParam do
  @moduledoc """
  Updates to a vault credential without changing its authentication method or destination configuration.

  ## Type

  `ExOpenAI.Components.RotateVaultCredentialAuthParamMcpOauth.t() | ExOpenAI.Components.RotateVaultCredentialAuthParamStaticBearer.t() | ExOpenAI.Components.RotateVaultCredentialAuthParamEnvironmentVariable.t()`
  """
  @type t() ::
          (ExOpenAI.Components.RotateVaultCredentialAuthParamMcpOauth.t()
           | ExOpenAI.Components.RotateVaultCredentialAuthParamStaticBearer.t())
          | ExOpenAI.Components.RotateVaultCredentialAuthParamEnvironmentVariable.t()
  @type input() ::
          (ExOpenAI.Components.RotateVaultCredentialAuthParamMcpOauth.input()
           | ExOpenAI.Components.RotateVaultCredentialAuthParamStaticBearer.input())
          | ExOpenAI.Components.RotateVaultCredentialAuthParamEnvironmentVariable.input()
end
