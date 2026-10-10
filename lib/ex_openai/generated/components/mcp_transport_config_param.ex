defmodule ExOpenAI.Components.McpTransportConfigParam do
  @moduledoc """
  The transport used to connect to an MCP server.

  ## Type

  `ExOpenAI.Components.McpTransportConfigParamHttp.t() | ExOpenAI.Components.McpTransportConfigParamStdio.t()`
  """
  @type t() ::
          ExOpenAI.Components.McpTransportConfigParamHttp.t()
          | ExOpenAI.Components.McpTransportConfigParamStdio.t()
  @type input() ::
          ExOpenAI.Components.McpTransportConfigParamHttp.input()
          | ExOpenAI.Components.McpTransportConfigParamStdio.input()
end
