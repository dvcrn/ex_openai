defmodule ExOpenAI.Components.CreateVaultCredentialAuthParam do
  @moduledoc """
  Authentication credentials for an MCP server or an OpenAI-hosted environment.

  ## Type

  `ExOpenAI.Components.CreateVaultCredentialAuthParamMcpOauth.t() | ExOpenAI.Components.CreateVaultCredentialAuthParamStaticBearer.t() | ExOpenAI.Components.CreateVaultCredentialAuthParamEnvironmentVariable.t()`
  """
  @type t() ::
          (ExOpenAI.Components.CreateVaultCredentialAuthParamMcpOauth.t()
           | ExOpenAI.Components.CreateVaultCredentialAuthParamStaticBearer.t())
          | ExOpenAI.Components.CreateVaultCredentialAuthParamEnvironmentVariable.t()
  @type input() ::
          (ExOpenAI.Components.CreateVaultCredentialAuthParamMcpOauth.input()
           | ExOpenAI.Components.CreateVaultCredentialAuthParamStaticBearer.input())
          | ExOpenAI.Components.CreateVaultCredentialAuthParamEnvironmentVariable.input()
end
