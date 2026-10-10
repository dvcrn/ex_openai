defmodule ExOpenAI.Components.DecisionInputContentParts do
  @moduledoc """
  Module for representing the OpenAI schema DecisionInputContentParts.

  ## Type

  `list(ExOpenAI.Components.DecisionInputText.t() | ExOpenAI.Components.DecisionInputImage.t())`

  ## Constraints

  * minItems: 0
  * maxItems: 16384
  """
  @type t() ::
          list(
            ExOpenAI.Components.DecisionInputText.t()
            | ExOpenAI.Components.DecisionInputImage.t()
          )
  @type input() ::
          list(
            ExOpenAI.Components.DecisionInputText.input()
            | ExOpenAI.Components.DecisionInputImage.input()
          )
end
