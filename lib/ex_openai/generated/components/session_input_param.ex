defmodule ExOpenAI.Components.SessionInputParam do
  @moduledoc """
  Input submitted to an existing session.

  ## Type

  `ExOpenAI.Components.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.t() | ExOpenAI.Components.SessionInputParamAgentSessionInputMessage.t() | ExOpenAI.Components.SessionInputParamAgentSessionInputCancel.t() | ExOpenAI.Components.SessionInputParamAgentSessionInputToolResult.t()`
  """
  @type t() ::
          ((ExOpenAI.Components.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.t()
            | ExOpenAI.Components.SessionInputParamAgentSessionInputMessage.t())
           | ExOpenAI.Components.SessionInputParamAgentSessionInputCancel.t())
          | ExOpenAI.Components.SessionInputParamAgentSessionInputToolResult.t()
  @type input() ::
          ((ExOpenAI.Components.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.input()
            | ExOpenAI.Components.SessionInputParamAgentSessionInputMessage.input())
           | ExOpenAI.Components.SessionInputParamAgentSessionInputCancel.input())
          | ExOpenAI.Components.SessionInputParamAgentSessionInputToolResult.input()
end
