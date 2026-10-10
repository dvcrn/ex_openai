defmodule ExOpenAI.Components.HostedTemplateSkillResource do
  @moduledoc """
  Safe metadata for a skill configured by an environment template.

  ## Type

  `ExOpenAI.Components.HostedTemplateSkillResourceSkillReference.t() | ExOpenAI.Components.HostedTemplateSkillResourceInline.t()`
  """
  @type t() ::
          ExOpenAI.Components.HostedTemplateSkillResourceSkillReference.t()
          | ExOpenAI.Components.HostedTemplateSkillResourceInline.t()
  @type input() ::
          ExOpenAI.Components.HostedTemplateSkillResourceSkillReference.input()
          | ExOpenAI.Components.HostedTemplateSkillResourceInline.input()
end
