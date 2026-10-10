defmodule ExOpenAI.Components.SubagentStatusResource do
  @moduledoc """
  The current status of a subagent.

  ## Type

  `:active | :closed`

  ## Allowed Values

  `"active"`, `"closed"`
  """
  @type t() :: :active | :closed
  @type input() :: (:active | :closed) | String.t()
end
