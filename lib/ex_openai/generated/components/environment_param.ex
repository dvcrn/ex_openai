defmodule ExOpenAI.Components.EnvironmentParam do
  @moduledoc """
  The execution environment and optional reusable template for a session.

  ## Type

  `ExOpenAI.Components.EnvironmentParamNone.t() | ExOpenAI.Components.EnvironmentParamOpenaiHosted.t() | ExOpenAI.Components.EnvironmentParamSelfHosted.t()`
  """
  @type t() ::
          (ExOpenAI.Components.EnvironmentParamNone.t()
           | ExOpenAI.Components.EnvironmentParamOpenaiHosted.t())
          | ExOpenAI.Components.EnvironmentParamSelfHosted.t()
  @type input() ::
          (ExOpenAI.Components.EnvironmentParamNone.input()
           | ExOpenAI.Components.EnvironmentParamOpenaiHosted.input())
          | ExOpenAI.Components.EnvironmentParamSelfHosted.input()
end
