defmodule ExOpenAI.Components.HostedSkillResource do
  @moduledoc """
  A skill installed in an OpenAI-hosted environment.

  ## Type

  `ExOpenAI.Components.HostedSkillResourceSkillReference.t() | ExOpenAI.Components.HostedSkillResourceInline.t()`
  """
  @type t() ::
          ExOpenAI.Components.HostedSkillResourceSkillReference.t()
          | ExOpenAI.Components.HostedSkillResourceInline.t()
  @type input() ::
          ExOpenAI.Components.HostedSkillResourceSkillReference.input()
          | ExOpenAI.Components.HostedSkillResourceInline.input()
end
