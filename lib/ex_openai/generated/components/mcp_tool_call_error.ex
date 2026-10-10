defmodule ExOpenAI.Components.MCPToolCallError do
  @moduledoc """
  Module for representing the OpenAI schema MCPToolCallError.

  ## Type

  `ExOpenAI.Components.MCPProtocolError.t() | ExOpenAI.Components.MCPToolExecutionError.t() | ExOpenAI.Components.HTTPError.t()`
  """
  @type t() ::
          (ExOpenAI.Components.MCPProtocolError.t()
           | ExOpenAI.Components.MCPToolExecutionError.t())
          | ExOpenAI.Components.HTTPError.t()
  @type input() ::
          (ExOpenAI.Components.MCPProtocolError.input()
           | ExOpenAI.Components.MCPToolExecutionError.input())
          | ExOpenAI.Components.HTTPError.input()
end
