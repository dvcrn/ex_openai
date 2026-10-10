defmodule ExOpenAI.Components.McpOauthTokenEndpointAuthResource do
  @moduledoc """
  The client authentication method used for OAuth token refresh.

  ## Type

  `ExOpenAI.Components.McpOauthTokenEndpointAuthResourceNone.t() | ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretBasic.t() | ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretPost.t()`
  """
  @type t() ::
          (ExOpenAI.Components.McpOauthTokenEndpointAuthResourceNone.t()
           | ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretBasic.t())
          | ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretPost.t()
  @type input() ::
          (ExOpenAI.Components.McpOauthTokenEndpointAuthResourceNone.input()
           | ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretBasic.input())
          | ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretPost.input()
end
