defmodule ExOpenAI.Components.AgentSessionRequiredActionTypeResource do
  @moduledoc """
  Module for representing the OpenAI schema AgentSessionRequiredActionTypeResource.

  ## Type

  `:computer_use_approval_request | :function_call | :environment_connection`

  ## Allowed Values

  `"computer_use_approval_request"`, `"function_call"`, `"environment_connection"`
  """
  @type t() :: (:computer_use_approval_request | :function_call) | :environment_connection
  @type input() ::
          ((:computer_use_approval_request | :function_call) | :environment_connection)
          | String.t()
end
