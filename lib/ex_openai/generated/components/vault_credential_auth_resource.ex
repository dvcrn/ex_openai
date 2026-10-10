defmodule ExOpenAI.Components.VaultCredentialAuthResource do
  @moduledoc """
  The authentication configuration of a vault credential, excluding secrets.

  ## Type

  `ExOpenAI.Components.VaultCredentialAuthResourceMcpOauth.t() | ExOpenAI.Components.VaultCredentialAuthResourceStaticBearer.t() | ExOpenAI.Components.VaultCredentialAuthResourceEnvironmentVariable.t()`
  """
  @type t() ::
          (ExOpenAI.Components.VaultCredentialAuthResourceMcpOauth.t()
           | ExOpenAI.Components.VaultCredentialAuthResourceStaticBearer.t())
          | ExOpenAI.Components.VaultCredentialAuthResourceEnvironmentVariable.t()
  @type input() ::
          (ExOpenAI.Components.VaultCredentialAuthResourceMcpOauth.input()
           | ExOpenAI.Components.VaultCredentialAuthResourceStaticBearer.input())
          | ExOpenAI.Components.VaultCredentialAuthResourceEnvironmentVariable.input()
end
