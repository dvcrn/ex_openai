defmodule ExOpenAI.Components.PersistedAgentToolConfigParam do
  @moduledoc """
  A tool that can be stored on a reusable agent without session credentials.

  ## Type

  `ExOpenAI.Components.PersistedAgentToolConfigParamFunction.t() | ExOpenAI.Components.PersistedAgentToolConfigParamToolSearch.t() | ExOpenAI.Components.PersistedAgentToolConfigParamProgrammaticToolCalling.t() | ExOpenAI.Components.PersistedAgentToolConfigParamMcp.t() | ExOpenAI.Components.PersistedAgentToolConfigParamWebSearch.t() | ExOpenAI.Components.PersistedAgentToolConfigParamComputerUse.t()`
  """
  @type t() ::
          ((((ExOpenAI.Components.PersistedAgentToolConfigParamFunction.t()
              | ExOpenAI.Components.PersistedAgentToolConfigParamToolSearch.t())
             | ExOpenAI.Components.PersistedAgentToolConfigParamProgrammaticToolCalling.t())
            | ExOpenAI.Components.PersistedAgentToolConfigParamMcp.t())
           | ExOpenAI.Components.PersistedAgentToolConfigParamWebSearch.t())
          | ExOpenAI.Components.PersistedAgentToolConfigParamComputerUse.t()
  @type input() ::
          ((((ExOpenAI.Components.PersistedAgentToolConfigParamFunction.input()
              | ExOpenAI.Components.PersistedAgentToolConfigParamToolSearch.input())
             | ExOpenAI.Components.PersistedAgentToolConfigParamProgrammaticToolCalling.input())
            | ExOpenAI.Components.PersistedAgentToolConfigParamMcp.input())
           | ExOpenAI.Components.PersistedAgentToolConfigParamWebSearch.input())
          | ExOpenAI.Components.PersistedAgentToolConfigParamComputerUse.input()
end
