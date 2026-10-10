defmodule ExOpenAI.Components.FunctionCallStatusResource do
  @moduledoc """
  The status of a tool call.

  ## Type

  `:in_progress | :completed | :failed | :incomplete`

  ## Allowed Values

  `"in_progress"`, `"completed"`, `"failed"`, `"incomplete"`
  """
  @type t() :: ((:in_progress | :completed) | :failed) | :incomplete
  @type input() :: (((:in_progress | :completed) | :failed) | :incomplete) | String.t()
end
