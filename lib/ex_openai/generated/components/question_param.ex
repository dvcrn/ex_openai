defmodule ExOpenAI.Components.QuestionParam do
  @moduledoc """
  A question about the request's input, with an optional correlation name.

  ## Type

  `ExOpenAI.Components.QuestionParamPredicate.t() | ExOpenAI.Components.QuestionParamChoice.t() | ExOpenAI.Components.QuestionParamScore.t()`
  """
  @type t() ::
          (ExOpenAI.Components.QuestionParamPredicate.t()
           | ExOpenAI.Components.QuestionParamChoice.t())
          | ExOpenAI.Components.QuestionParamScore.t()
  @type input() ::
          (ExOpenAI.Components.QuestionParamPredicate.input()
           | ExOpenAI.Components.QuestionParamChoice.input())
          | ExOpenAI.Components.QuestionParamScore.input()
end
