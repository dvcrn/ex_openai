defmodule ExOpenAI.Components.HostedTemplateFileResource do
  @moduledoc """
  Safe metadata for a file configured by an environment template.

  ## Type

  `ExOpenAI.Components.HostedTemplateFileResourceFileId.t() | ExOpenAI.Components.HostedTemplateFileResourceInline.t()`
  """
  @type t() ::
          ExOpenAI.Components.HostedTemplateFileResourceFileId.t()
          | ExOpenAI.Components.HostedTemplateFileResourceInline.t()
  @type input() ::
          ExOpenAI.Components.HostedTemplateFileResourceFileId.input()
          | ExOpenAI.Components.HostedTemplateFileResourceInline.input()
end
