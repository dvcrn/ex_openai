defmodule ExOpenAI.Components.ExternalStorageStatus do
  @moduledoc """
  Module for representing the OpenAI schema ExternalStorageStatus.

  ## Type

  `:pending | :validated | :unhealthy`

  ## Allowed Values

  `"pending"`, `"validated"`, `"unhealthy"`
  """
  @type t() :: (:pending | :validated) | :unhealthy
  @type input() :: ((:pending | :validated) | :unhealthy) | String.t()
end
