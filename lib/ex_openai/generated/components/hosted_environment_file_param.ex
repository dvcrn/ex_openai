defmodule ExOpenAI.Components.HostedEnvironmentFileParam do
  @moduledoc """
  A file materialized in an OpenAI-hosted execution environment.

  ## Type

  `ExOpenAI.Components.HostedEnvironmentFileParamFileId.t() | ExOpenAI.Components.HostedEnvironmentFileParamInline.t()`
  """
  @type t() ::
          ExOpenAI.Components.HostedEnvironmentFileParamFileId.t()
          | ExOpenAI.Components.HostedEnvironmentFileParamInline.t()
  @type input() ::
          ExOpenAI.Components.HostedEnvironmentFileParamFileId.input()
          | ExOpenAI.Components.HostedEnvironmentFileParamInline.input()
end
