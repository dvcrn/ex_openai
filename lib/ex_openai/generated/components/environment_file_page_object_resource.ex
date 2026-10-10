defmodule ExOpenAI.Components.EnvironmentFilePageObjectResource do
  @moduledoc """
  The object type for a page of files in an execution environment.

  ## Type

  `:page`

  ## Allowed Values

  `"page"`
  """
  @type t() :: :page
  @type input() :: :page | String.t()
end
