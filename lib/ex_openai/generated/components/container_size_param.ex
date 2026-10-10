defmodule ExOpenAI.Components.ContainerSizeParam do
  @moduledoc """
  The CPU and memory tier for a new OpenAI-hosted session environment.

  ## Type

  `:small | :medium | :large`

  ## Allowed Values

  `"small"`, `"medium"`, `"large"`
  """
  @type t() :: (:small | :medium) | :large
  @type input() :: ((:small | :medium) | :large) | String.t()
end
