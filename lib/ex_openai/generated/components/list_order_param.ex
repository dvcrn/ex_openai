defmodule ExOpenAI.Components.ListOrderParam do
  @moduledoc """
  The order in which paginated resources are returned.

  ## Type

  `:asc | :desc`

  ## Allowed Values

  `"asc"`, `"desc"`
  """
  @type t() :: :asc | :desc
  @type input() :: (:asc | :desc) | String.t()
end
