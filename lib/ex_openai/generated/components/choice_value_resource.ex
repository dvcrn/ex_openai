defmodule ExOpenAI.Components.ChoiceValueResource do
  @moduledoc """
  Choice values are typed: a string and a boolean with the same text are distinct.

  ## Type

  `String.t() | boolean()`
  """
  @type t() :: String.t() | boolean()
  @type input() :: String.t() | boolean()
end
