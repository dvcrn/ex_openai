defmodule ExOpenAI.Components.PersistedMcpTransportResource do
  @moduledoc """
  A credential-free transport used to connect to an MCP server.

  ## Type

  `ExOpenAI.Components.PersistedMcpTransportResourceHttp.t() | ExOpenAI.Components.PersistedMcpTransportResourceStdio.t()`
  """
  @type t() ::
          ExOpenAI.Components.PersistedMcpTransportResourceHttp.t()
          | ExOpenAI.Components.PersistedMcpTransportResourceStdio.t()
  @type input() ::
          ExOpenAI.Components.PersistedMcpTransportResourceHttp.input()
          | ExOpenAI.Components.PersistedMcpTransportResourceStdio.input()
end
