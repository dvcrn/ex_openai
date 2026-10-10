defmodule ExOpenAI.Components.SessionRequiredActionResource do
  @moduledoc """
  An action that must be completed before a session can continue.

  ## Type

  `ExOpenAI.Components.SessionRequiredActionResourceComputerUseApprovalRequest.t() | ExOpenAI.Components.SessionRequiredActionResourceFunctionCall.t() | ExOpenAI.Components.SessionRequiredActionResourceEnvironmentConnection.t()`
  """
  @type t() ::
          (ExOpenAI.Components.SessionRequiredActionResourceComputerUseApprovalRequest.t()
           | ExOpenAI.Components.SessionRequiredActionResourceFunctionCall.t())
          | ExOpenAI.Components.SessionRequiredActionResourceEnvironmentConnection.t()
  @type input() ::
          (ExOpenAI.Components.SessionRequiredActionResourceComputerUseApprovalRequest.input()
           | ExOpenAI.Components.SessionRequiredActionResourceFunctionCall.input())
          | ExOpenAI.Components.SessionRequiredActionResourceEnvironmentConnection.input()
end
