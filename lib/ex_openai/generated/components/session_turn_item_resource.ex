defmodule ExOpenAI.Components.SessionTurnItemResource do
  @moduledoc """
  An item associated with a session turn.

  ## Type

  `ExOpenAI.Components.MessageItemResource.t() | ExOpenAI.Components.ReasoningItemResource.t() | ExOpenAI.Components.FunctionCallItemResource.t() | ExOpenAI.Components.FunctionCallOutputItemResource.t() | ExOpenAI.Components.AgentMessageItemResource.t() | ExOpenAI.Components.McpCallItemResource.t() | ExOpenAI.Components.ComputerUseCallItemResource.t() | ExOpenAI.Components.BrowserAuthenticationRequestItemResource.t() | ExOpenAI.Components.ComputerUseApprovalRequestResultItemResource.t() | ExOpenAI.Components.WebSearchCallItemResource.t() | ExOpenAI.Components.CommandExecutionItemResource.t() | ExOpenAI.Components.CreateSubagentCallItemResource.t() | ExOpenAI.Components.SendSubagentInputCallItemResource.t() | ExOpenAI.Components.ResumeSubagentCallItemResource.t() | ExOpenAI.Components.WaitForSubagentsCallItemResource.t() | ExOpenAI.Components.InterruptSubagentCallItemResource.t() | ExOpenAI.Components.CloseSubagentCallItemResource.t()`
  """
  @type t() ::
          (((((((((((((((ExOpenAI.Components.MessageItemResource.t()
                         | ExOpenAI.Components.ReasoningItemResource.t())
                        | ExOpenAI.Components.FunctionCallItemResource.t())
                       | ExOpenAI.Components.FunctionCallOutputItemResource.t())
                      | ExOpenAI.Components.AgentMessageItemResource.t())
                     | ExOpenAI.Components.McpCallItemResource.t())
                    | ExOpenAI.Components.ComputerUseCallItemResource.t())
                   | ExOpenAI.Components.BrowserAuthenticationRequestItemResource.t())
                  | ExOpenAI.Components.ComputerUseApprovalRequestResultItemResource.t())
                 | ExOpenAI.Components.WebSearchCallItemResource.t())
                | ExOpenAI.Components.CommandExecutionItemResource.t())
               | ExOpenAI.Components.CreateSubagentCallItemResource.t())
              | ExOpenAI.Components.SendSubagentInputCallItemResource.t())
             | ExOpenAI.Components.ResumeSubagentCallItemResource.t())
            | ExOpenAI.Components.WaitForSubagentsCallItemResource.t())
           | ExOpenAI.Components.InterruptSubagentCallItemResource.t())
          | ExOpenAI.Components.CloseSubagentCallItemResource.t()
  @type input() ::
          (((((((((((((((ExOpenAI.Components.MessageItemResource.input()
                         | ExOpenAI.Components.ReasoningItemResource.input())
                        | ExOpenAI.Components.FunctionCallItemResource.input())
                       | ExOpenAI.Components.FunctionCallOutputItemResource.input())
                      | ExOpenAI.Components.AgentMessageItemResource.input())
                     | ExOpenAI.Components.McpCallItemResource.input())
                    | ExOpenAI.Components.ComputerUseCallItemResource.input())
                   | ExOpenAI.Components.BrowserAuthenticationRequestItemResource.input())
                  | ExOpenAI.Components.ComputerUseApprovalRequestResultItemResource.input())
                 | ExOpenAI.Components.WebSearchCallItemResource.input())
                | ExOpenAI.Components.CommandExecutionItemResource.input())
               | ExOpenAI.Components.CreateSubagentCallItemResource.input())
              | ExOpenAI.Components.SendSubagentInputCallItemResource.input())
             | ExOpenAI.Components.ResumeSubagentCallItemResource.input())
            | ExOpenAI.Components.WaitForSubagentsCallItemResource.input())
           | ExOpenAI.Components.InterruptSubagentCallItemResource.input())
          | ExOpenAI.Components.CloseSubagentCallItemResource.input()
end
