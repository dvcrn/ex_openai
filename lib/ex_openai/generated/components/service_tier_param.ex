defmodule ExOpenAI.Components.ServiceTierParam do
  @moduledoc """
  The service tier used for model requests.

  ## Type

  `:auto | :default | :flex | :priority | :fast`

  ## Allowed Values

  `"auto"`, `"default"`, `"flex"`, `"priority"`, `"fast"`
  """
  @type t() :: (((:auto | :default) | :flex) | :priority) | :fast
  @type input() :: ((((:auto | :default) | :flex) | :priority) | :fast) | String.t()
end
