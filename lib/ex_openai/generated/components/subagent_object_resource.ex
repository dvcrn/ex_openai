defmodule ExOpenAI.Components.SubagentObjectResource do
  @moduledoc """
  The object type for a subagent.

  ## Type

  `:"agent.session.subagent"`

  ## Allowed Values

  `"agent.session.subagent"`
  """
  @type t() :: :"agent.session.subagent"
  @type input() :: :"agent.session.subagent" | String.t()
end
