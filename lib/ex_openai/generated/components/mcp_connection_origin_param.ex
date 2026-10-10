defmodule ExOpenAI.Components.McpConnectionOriginParam do
  @moduledoc """
  Where outbound MCP HTTP connections originate.

  ## Type

  `:service | :environment`

  ## Allowed Values

  `"service"`, `"environment"`
  """
  @type t() :: :service | :environment
  @type input() :: (:service | :environment) | String.t()
end
