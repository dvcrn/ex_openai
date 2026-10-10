defmodule ExOpenAI.Components.BetaMCPToolCallError do
  @moduledoc """
  Module for representing the OpenAI schema BetaMCPToolCallError.

  ## Type

  `ExOpenAI.Components.BetaMCPProtocolError.t() | ExOpenAI.Components.BetaMCPToolExecutionError.t() | ExOpenAI.Components.BetaHTTPError.t()`
  """
  @type t() ::
          (ExOpenAI.Components.BetaMCPProtocolError.t()
           | ExOpenAI.Components.BetaMCPToolExecutionError.t())
          | ExOpenAI.Components.BetaHTTPError.t()
  @type input() ::
          (ExOpenAI.Components.BetaMCPProtocolError.input()
           | ExOpenAI.Components.BetaMCPToolExecutionError.input())
          | ExOpenAI.Components.BetaHTTPError.input()
end
