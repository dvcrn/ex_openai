defmodule ExOpenAI.Components.McpTransportResource do
  @moduledoc """
  The transport used to connect to an MCP server.

  ## Type

  `ExOpenAI.Components.McpTransportResourceHttp.t() | ExOpenAI.Components.McpTransportResourceStdio.t()`
  """
  @type t() ::
          ExOpenAI.Components.McpTransportResourceHttp.t()
          | ExOpenAI.Components.McpTransportResourceStdio.t()
  @type input() ::
          ExOpenAI.Components.McpTransportResourceHttp.input()
          | ExOpenAI.Components.McpTransportResourceStdio.input()
end
