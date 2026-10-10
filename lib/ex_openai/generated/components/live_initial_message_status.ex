defmodule ExOpenAI.Components.LiveInitialMessageStatus do
  @moduledoc """
  Module for representing the OpenAI schema LiveInitialMessageStatus.

  ## Type

  `:incomplete | :completed`

  ## Allowed Values

  `"incomplete"`, `"completed"`
  """
  @type t() :: :incomplete | :completed
  @type input() :: (:incomplete | :completed) | String.t()
end
