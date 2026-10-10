defmodule ExOpenAI.Components.HostedEnvironmentFileResource do
  @moduledoc """
  Metadata for a file materialized in an OpenAI-hosted execution environment.

  ## Type

  `ExOpenAI.Components.HostedEnvironmentFileResourceFileId.t() | ExOpenAI.Components.HostedEnvironmentFileResourceInline.t()`
  """
  @type t() ::
          ExOpenAI.Components.HostedEnvironmentFileResourceFileId.t()
          | ExOpenAI.Components.HostedEnvironmentFileResourceInline.t()
  @type input() ::
          ExOpenAI.Components.HostedEnvironmentFileResourceFileId.input()
          | ExOpenAI.Components.HostedEnvironmentFileResourceInline.input()
end
