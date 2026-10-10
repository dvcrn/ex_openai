defmodule ExOpenAI.Components.TurnStatusResource do
  @moduledoc """
  The current status of a turn.

  ## Type

  `:queued | :in_progress | :waiting | :completed | :failed | :cancelled`

  ## Allowed Values

  `"queued"`, `"in_progress"`, `"waiting"`, `"completed"`, `"failed"`, `"cancelled"`
  """
  @type t() :: ((((:queued | :in_progress) | :waiting) | :completed) | :failed) | :cancelled
  @type input() ::
          (((((:queued | :in_progress) | :waiting) | :completed) | :failed) | :cancelled)
          | String.t()
end
