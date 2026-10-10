defmodule ExOpenAI.Components.AgentToolConfigParam do
  @moduledoc """
  A tool available to the agent.

  ## Type

  `ExOpenAI.Components.AgentToolConfigParamFunction.t() | ExOpenAI.Components.AgentToolConfigParamToolSearch.t() | ExOpenAI.Components.AgentToolConfigParamProgrammaticToolCalling.t() | ExOpenAI.Components.AgentToolConfigParamMcp.t() | ExOpenAI.Components.AgentToolConfigParamWebSearch.t() | ExOpenAI.Components.AgentToolConfigParamComputerUse.t()`
  """
  @type t() ::
          ((((ExOpenAI.Components.AgentToolConfigParamFunction.t()
              | ExOpenAI.Components.AgentToolConfigParamToolSearch.t())
             | ExOpenAI.Components.AgentToolConfigParamProgrammaticToolCalling.t())
            | ExOpenAI.Components.AgentToolConfigParamMcp.t())
           | ExOpenAI.Components.AgentToolConfigParamWebSearch.t())
          | ExOpenAI.Components.AgentToolConfigParamComputerUse.t()
  @type input() ::
          ((((ExOpenAI.Components.AgentToolConfigParamFunction.input()
              | ExOpenAI.Components.AgentToolConfigParamToolSearch.input())
             | ExOpenAI.Components.AgentToolConfigParamProgrammaticToolCalling.input())
            | ExOpenAI.Components.AgentToolConfigParamMcp.input())
           | ExOpenAI.Components.AgentToolConfigParamWebSearch.input())
          | ExOpenAI.Components.AgentToolConfigParamComputerUse.input()
end
