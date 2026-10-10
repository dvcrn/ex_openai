defmodule :"Elixir.ExOpenAI.Components.store" do
  @moduledoc """
  Whether to store the session for later forking and recording download. Defaults to false for new sessions.

  ## Type

  `boolean()`
  """
  @type t() :: boolean()
  @type input() :: boolean()
end
