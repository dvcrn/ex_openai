defmodule ExOpenAI.Components.LiveToolChoiceValueEnum do
  @moduledoc """
  Module for representing the OpenAI schema LiveToolChoiceValueEnum.

  ## Type

  `:none | :auto | :required`

  ## Allowed Values

  `"none"`, `"auto"`, `"required"`
  """
  @type t() :: (:none | :auto) | :required
  @type input() :: ((:none | :auto) | :required) | String.t()
end
