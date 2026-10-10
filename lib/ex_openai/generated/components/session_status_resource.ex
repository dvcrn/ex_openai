defmodule ExOpenAI.Components.SessionStatusResource do
  @moduledoc """
  The current status of a session.

  ## Type

  `:idle | :in_progress | :requires_action | :failed`

  ## Allowed Values

  `"idle"`, `"in_progress"`, `"requires_action"`, `"failed"`
  """
  @type t() :: ((:idle | :in_progress) | :requires_action) | :failed
  @type input() :: (((:idle | :in_progress) | :requires_action) | :failed) | String.t()
end
