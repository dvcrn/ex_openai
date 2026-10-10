defmodule ExOpenAI.Components.MessagePhaseResource do
  @moduledoc """
  The phase of an assistant message.

  ## Type

  `:commentary | :final_answer`

  ## Allowed Values

  `"commentary"`, `"final_answer"`
  """
  @type t() :: :commentary | :final_answer
  @type input() :: (:commentary | :final_answer) | String.t()
end
