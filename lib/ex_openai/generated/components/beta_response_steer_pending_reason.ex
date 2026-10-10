defmodule ExOpenAI.Components.BetaResponseSteerPendingReason do
  @moduledoc """
  An extensible enum describing why accepted steering input is still queued.
  Clients should handle unknown values because additional reasons may be
  introduced. Known values include:
  - `waiting_for_required_input`: The response is waiting for the tool results or approval decisions identified by `required_input`.


  ## Type

  `:waiting_for_required_input | String.t()`
  """
  @type t() :: :waiting_for_required_input | String.t()
  @type input() :: (:waiting_for_required_input | String.t()) | String.t()
end
