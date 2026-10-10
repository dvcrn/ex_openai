defmodule ExOpenAI.Components.EnvironmentTypeResource do
  @moduledoc """
  The kind of execution environment.

  ## Type

  `:openai_hosted | :self_hosted`

  ## Allowed Values

  `"openai_hosted"`, `"self_hosted"`
  """
  @type t() :: :openai_hosted | :self_hosted
  @type input() :: (:openai_hosted | :self_hosted) | String.t()
end
