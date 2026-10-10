defmodule ExOpenAI.Components.BetaWebSearchCallStatus do
  @moduledoc """
  Module for representing the OpenAI schema BetaWebSearchCallStatus.

  ## Type

  `:in_progress | :searching | :completed | :failed | :incomplete`

  ## Allowed Values

  `"in_progress"`, `"searching"`, `"completed"`, `"failed"`, `"incomplete"`
  """
  @type t() :: (((:in_progress | :searching) | :completed) | :failed) | :incomplete
  @type input() ::
          ((((:in_progress | :searching) | :completed) | :failed) | :incomplete) | String.t()
end
