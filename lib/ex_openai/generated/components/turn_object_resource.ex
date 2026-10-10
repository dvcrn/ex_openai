defmodule ExOpenAI.Components.TurnObjectResource do
  @moduledoc """
  The object type for a turn.

  ## Type

  `:"agent.session.turn"`

  ## Allowed Values

  `"agent.session.turn"`
  """
  @type t() :: :"agent.session.turn"
  @type input() :: :"agent.session.turn" | String.t()
end
