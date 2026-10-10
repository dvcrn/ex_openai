defmodule ExOpenAI.Components.PersistedAgentToolResource do
  @moduledoc """
  A credential-free tool available to a reusable agent.

  ## Type

  `ExOpenAI.Components.PersistedAgentToolResourceFunction.t() | ExOpenAI.Components.PersistedAgentToolResourceToolSearch.t() | ExOpenAI.Components.PersistedAgentToolResourceProgrammaticToolCalling.t() | ExOpenAI.Components.PersistedAgentToolResourceMcp.t() | ExOpenAI.Components.PersistedAgentToolResourceWebSearch.t() | ExOpenAI.Components.PersistedAgentToolResourceComputerUse.t()`
  """
  @type t() ::
          ((((ExOpenAI.Components.PersistedAgentToolResourceFunction.t()
              | ExOpenAI.Components.PersistedAgentToolResourceToolSearch.t())
             | ExOpenAI.Components.PersistedAgentToolResourceProgrammaticToolCalling.t())
            | ExOpenAI.Components.PersistedAgentToolResourceMcp.t())
           | ExOpenAI.Components.PersistedAgentToolResourceWebSearch.t())
          | ExOpenAI.Components.PersistedAgentToolResourceComputerUse.t()
  @type input() ::
          ((((ExOpenAI.Components.PersistedAgentToolResourceFunction.input()
              | ExOpenAI.Components.PersistedAgentToolResourceToolSearch.input())
             | ExOpenAI.Components.PersistedAgentToolResourceProgrammaticToolCalling.input())
            | ExOpenAI.Components.PersistedAgentToolResourceMcp.input())
           | ExOpenAI.Components.PersistedAgentToolResourceWebSearch.input())
          | ExOpenAI.Components.PersistedAgentToolResourceComputerUse.input()
end
