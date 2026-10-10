defmodule ExOpenAI.Components.EnvironmentResource do
  @moduledoc """
  The execution environment for a session.

  ## Type

  `ExOpenAI.Components.EnvironmentResourceNone.t() | ExOpenAI.Components.EnvironmentResourceOpenaiHosted.t() | ExOpenAI.Components.EnvironmentResourceSelfHosted.t()`
  """
  @type t() ::
          (ExOpenAI.Components.EnvironmentResourceNone.t()
           | ExOpenAI.Components.EnvironmentResourceOpenaiHosted.t())
          | ExOpenAI.Components.EnvironmentResourceSelfHosted.t()
  @type input() ::
          (ExOpenAI.Components.EnvironmentResourceNone.input()
           | ExOpenAI.Components.EnvironmentResourceOpenaiHosted.input())
          | ExOpenAI.Components.EnvironmentResourceSelfHosted.input()
end
