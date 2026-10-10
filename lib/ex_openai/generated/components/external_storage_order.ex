defmodule ExOpenAI.Components.ExternalStorageOrder do
  @moduledoc """
  Module for representing the OpenAI schema ExternalStorageOrder.

  ## Type

  `:asc | :desc`

  ## Allowed Values

  `"asc"`, `"desc"`
  """
  @type t() :: :asc | :desc
  @type input() :: (:asc | :desc) | String.t()
end
