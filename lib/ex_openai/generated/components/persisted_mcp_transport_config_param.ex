defmodule ExOpenAI.Components.PersistedMcpTransportConfigParam do
  @moduledoc """
  A credential-free transport used to connect to an MCP server.

  ## Type

  `ExOpenAI.Components.PersistedMcpTransportConfigParamHttp.t() | ExOpenAI.Components.PersistedMcpTransportConfigParamStdio.t()`
  """
  @type t() ::
          ExOpenAI.Components.PersistedMcpTransportConfigParamHttp.t()
          | ExOpenAI.Components.PersistedMcpTransportConfigParamStdio.t()
  @type input() ::
          ExOpenAI.Components.PersistedMcpTransportConfigParamHttp.input()
          | ExOpenAI.Components.PersistedMcpTransportConfigParamStdio.input()
end
