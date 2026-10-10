defmodule ExOpenAI.Components.AnswerResource do
  @moduledoc """
  A completed question always includes its name, including null when unnamed.

  ## Type

  `ExOpenAI.Components.AnswerResourcePredicate.t() | ExOpenAI.Components.AnswerResourceChoice.t() | ExOpenAI.Components.AnswerResourceScore.t() | ExOpenAI.Components.AnswerResourceRefusal.t()`
  """
  @type t() ::
          ((ExOpenAI.Components.AnswerResourcePredicate.t()
            | ExOpenAI.Components.AnswerResourceChoice.t())
           | ExOpenAI.Components.AnswerResourceScore.t())
          | ExOpenAI.Components.AnswerResourceRefusal.t()
  @type input() ::
          ((ExOpenAI.Components.AnswerResourcePredicate.input()
            | ExOpenAI.Components.AnswerResourceChoice.input())
           | ExOpenAI.Components.AnswerResourceScore.input())
          | ExOpenAI.Components.AnswerResourceRefusal.input()
end
