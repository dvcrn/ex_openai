defmodule :"Elixir.ExOpenAI.Components.input" do
  @moduledoc """
  Ordered text-only history supplied before startup. Supports developer, user, and assistant messages with one text part each; at most 128 messages and 8,192 rendered tokens in total.

  ## Type

  `list(ExOpenAI.Components.LiveInitialItem.t())`

  ## Constraints

  * maxItems: 128
  """
  @type t() :: list(ExOpenAI.Components.LiveInitialItem.t())
  @type input() :: list(ExOpenAI.Components.LiveInitialItem.input())
end
