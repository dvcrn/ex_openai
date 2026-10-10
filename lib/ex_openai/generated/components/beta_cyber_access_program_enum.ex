defmodule ExOpenAI.Components.BetaCyberAccessProgramEnum do
  @moduledoc """
  Module for representing the OpenAI schema BetaCyberAccessProgramEnum.

  ## Type

  `:standard | :daybreak_blue | :daybreak_red`

  ## Allowed Values

  `"standard"`, `"daybreak_blue"`, `"daybreak_red"`
  """
  @type t() :: (:standard | :daybreak_blue) | :daybreak_red
  @type input() :: ((:standard | :daybreak_blue) | :daybreak_red) | String.t()
end
