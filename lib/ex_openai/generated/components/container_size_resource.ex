defmodule ExOpenAI.Components.ContainerSizeResource do
  @moduledoc """
  The effective CPU and memory tier of an OpenAI-hosted environment.

  ## Type

  `:small | :medium | :large`

  ## Allowed Values

  `"small"`, `"medium"`, `"large"`
  """
  @type t() :: (:small | :medium) | :large
  @type input() :: ((:small | :medium) | :large) | String.t()
end
