defmodule ExOpenAI.Components.LiveInitialItem do
  @moduledoc """
  A developer, user, or assistant message supplied as text history before the Live session starts.

  ## Type

  `ExOpenAI.Components.LiveInitialDeveloperMessageItemParam.t() | ExOpenAI.Components.LiveInitialUserMessageItemParam.t() | ExOpenAI.Components.LiveInitialAssistantMessageItemParam.t()`
  """
  @type t() ::
          (ExOpenAI.Components.LiveInitialDeveloperMessageItemParam.t()
           | ExOpenAI.Components.LiveInitialUserMessageItemParam.t())
          | ExOpenAI.Components.LiveInitialAssistantMessageItemParam.t()
  @type input() ::
          (ExOpenAI.Components.LiveInitialDeveloperMessageItemParam.input()
           | ExOpenAI.Components.LiveInitialUserMessageItemParam.input())
          | ExOpenAI.Components.LiveInitialAssistantMessageItemParam.input()
end
