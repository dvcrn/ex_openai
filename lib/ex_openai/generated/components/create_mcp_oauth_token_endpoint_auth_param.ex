defmodule ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParam do
  @moduledoc """
  Client authentication credentials for OAuth token refresh.

  ## Type

  `ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamNone.t() | ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.t() | ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.t()`
  """
  @type t() ::
          (ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamNone.t()
           | ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.t())
          | ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.t()
  @type input() ::
          (ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamNone.input()
           | ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretBasic.input())
          | ExOpenAI.Components.CreateMcpOauthTokenEndpointAuthParamClientSecretPost.input()
end
