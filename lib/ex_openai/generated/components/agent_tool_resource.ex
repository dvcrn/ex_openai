defmodule ExOpenAI.Components.AgentToolResource do
  @moduledoc """
  A tool available to the agent.

  ## Type

  `ExOpenAI.Components.AgentToolResourceFunction.t() | ExOpenAI.Components.AgentToolResourceProgrammaticToolCalling.t() | ExOpenAI.Components.AgentToolResourceMcp.t() | ExOpenAI.Components.AgentToolResourceWebSearch.t() | ExOpenAI.Components.AgentToolResourceComputerUse.t()`
  """
  @type t() ::
          (((ExOpenAI.Components.AgentToolResourceFunction.t()
             | ExOpenAI.Components.AgentToolResourceProgrammaticToolCalling.t())
            | ExOpenAI.Components.AgentToolResourceMcp.t())
           | ExOpenAI.Components.AgentToolResourceWebSearch.t())
          | ExOpenAI.Components.AgentToolResourceComputerUse.t()
  @type input() ::
          (((ExOpenAI.Components.AgentToolResourceFunction.input()
             | ExOpenAI.Components.AgentToolResourceProgrammaticToolCalling.input())
            | ExOpenAI.Components.AgentToolResourceMcp.input())
           | ExOpenAI.Components.AgentToolResourceWebSearch.input())
          | ExOpenAI.Components.AgentToolResourceComputerUse.input()
end
