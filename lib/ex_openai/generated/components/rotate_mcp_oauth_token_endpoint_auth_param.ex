defmodule ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParam do
  @moduledoc """
  Client-secret updates that preserve the credential's OAuth authentication method.

  ## Type

  `ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.t() | ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.t()`
  """
  @type t() ::
          ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.t()
          | ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.t()
  @type input() ::
          ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretBasic.input()
          | ExOpenAI.Components.RotateMcpOauthTokenEndpointAuthParamClientSecretPost.input()
end
