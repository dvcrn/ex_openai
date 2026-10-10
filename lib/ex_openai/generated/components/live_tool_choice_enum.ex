defmodule ExOpenAI.Components.LiveToolChoiceEnum do
  @moduledoc """
  Module for representing the OpenAI schema LiveToolChoiceEnum.

  ## Type

  `:auto | :none | :required`

  ## Allowed Values

  `"auto"`, `"none"`, `"required"`
  """
  @type t() :: (:auto | :none) | :required
  @type input() :: ((:auto | :none) | :required) | String.t()
end
