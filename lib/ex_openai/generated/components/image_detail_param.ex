defmodule ExOpenAI.Components.ImageDetailParam do
  @moduledoc """
  Module for representing the OpenAI schema ImageDetailParam.

  ## Type

  `:low | :high | :auto | :original`

  ## Allowed Values

  `"low"`, `"high"`, `"auto"`, `"original"`
  """
  @type t() :: ((:low | :high) | :auto) | :original
  @type input() :: (((:low | :high) | :auto) | :original) | String.t()
end
