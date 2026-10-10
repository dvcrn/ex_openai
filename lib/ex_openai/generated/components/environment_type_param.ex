defmodule ExOpenAI.Components.EnvironmentTypeParam do
  @moduledoc """
  The hosting type of an execution environment.

  ## Type

  `:openai_hosted`

  ## Allowed Values

  `"openai_hosted"`
  """
  @type t() :: :openai_hosted
  @type input() :: :openai_hosted | String.t()
end
