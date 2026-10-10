defmodule ExOpenAI.Components.BrowserOriginAccessDecisionParam do
  @moduledoc """
  The user's decision for a browser origin access request.

  ## Type

  `:approve | :deny | :cancel`

  ## Allowed Values

  `"approve"`, `"deny"`, `"cancel"`
  """
  @type t() :: (:approve | :deny) | :cancel
  @type input() :: ((:approve | :deny) | :cancel) | String.t()
end
