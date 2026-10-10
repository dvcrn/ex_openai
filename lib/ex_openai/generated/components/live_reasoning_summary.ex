defmodule ExOpenAI.Components.LiveReasoningSummary do
  @moduledoc """
  Module for representing the OpenAI schema LiveReasoningSummary.

  ## Type

  `:concise | :detailed | :auto`

  ## Allowed Values

  `"concise"`, `"detailed"`, `"auto"`
  """
  @type t() :: (:concise | :detailed) | :auto
  @type input() :: ((:concise | :detailed) | :auto) | String.t()
end
