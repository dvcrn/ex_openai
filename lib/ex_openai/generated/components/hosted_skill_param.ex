defmodule ExOpenAI.Components.HostedSkillParam do
  @moduledoc """
  A skill installed in an OpenAI-hosted environment.

  ## Type

  `ExOpenAI.Components.HostedSkillParamSkillReference.t() | ExOpenAI.Components.HostedSkillParamInline.t()`
  """
  @type t() ::
          ExOpenAI.Components.HostedSkillParamSkillReference.t()
          | ExOpenAI.Components.HostedSkillParamInline.t()
  @type input() ::
          ExOpenAI.Components.HostedSkillParamSkillReference.input()
          | ExOpenAI.Components.HostedSkillParamInline.input()
end
