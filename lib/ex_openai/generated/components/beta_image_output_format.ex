defmodule ExOpenAI.Components.BetaImageOutputFormat do
  @moduledoc """
  Module for representing the OpenAI schema BetaImageOutputFormat.

  ## Type

  `:png | :webp | :jpeg`

  ## Allowed Values

  `"png"`, `"webp"`, `"jpeg"`
  """
  @type t() :: (:png | :webp) | :jpeg
  @type input() :: ((:png | :webp) | :jpeg) | String.t()
end
