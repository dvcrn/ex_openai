defmodule ExOpenAI.Components.BetaImageBackground do
  @moduledoc """
  Module for representing the OpenAI schema BetaImageBackground.

  ## Type

  `:transparent | :opaque | :auto`

  ## Allowed Values

  `"transparent"`, `"opaque"`, `"auto"`
  """
  @type t() :: (:transparent | :opaque) | :auto
  @type input() :: ((:transparent | :opaque) | :auto) | String.t()
end
