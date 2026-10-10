defmodule ExOpenAI.Components.ServiceTierResource do
  @moduledoc """
  The service-tier policy configured for an agent.

  ## Type

  `:auto | :default | :flex | :priority | :fast | :ultrafast`

  ## Allowed Values

  `"auto"`, `"default"`, `"flex"`, `"priority"`, `"fast"`, `"ultrafast"`
  """
  @type t() :: ((((:auto | :default) | :flex) | :priority) | :fast) | :ultrafast
  @type input() ::
          (((((:auto | :default) | :flex) | :priority) | :fast) | :ultrafast) | String.t()
end
