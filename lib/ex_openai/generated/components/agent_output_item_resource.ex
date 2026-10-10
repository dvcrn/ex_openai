defmodule ExOpenAI.Components.AgentOutputItemResource do
  @moduledoc """
  An output item produced by an agent.

  ## Type

  `ExOpenAI.Components.AssistantMessageItemResource.t() | ExOpenAI.Components.ReasoningItemResource.t() | ExOpenAI.Components.FunctionCallItemResource.t() | ExOpenAI.Components.McpCallItemResource.t() | ExOpenAI.Components.ComputerUseCallItemResource.t() | ExOpenAI.Components.BrowserAuthenticationRequestItemResource.t() | ExOpenAI.Components.WebSearchCallItemResource.t() | ExOpenAI.Components.CommandExecutionItemResource.t() | ExOpenAI.Components.CreateSubagentCallItemResource.t() | ExOpenAI.Components.SendSubagentInputCallItemResource.t() | ExOpenAI.Components.ResumeSubagentCallItemResource.t() | ExOpenAI.Components.WaitForSubagentsCallItemResource.t() | ExOpenAI.Components.InterruptSubagentCallItemResource.t() | ExOpenAI.Components.CloseSubagentCallItemResource.t()`
  """
  @type t() ::
          ((((((((((((ExOpenAI.Components.AssistantMessageItemResource.t()
                      | ExOpenAI.Components.ReasoningItemResource.t())
                     | ExOpenAI.Components.FunctionCallItemResource.t())
                    | ExOpenAI.Components.McpCallItemResource.t())
                   | ExOpenAI.Components.ComputerUseCallItemResource.t())
                  | ExOpenAI.Components.BrowserAuthenticationRequestItemResource.t())
                 | ExOpenAI.Components.WebSearchCallItemResource.t())
                | ExOpenAI.Components.CommandExecutionItemResource.t())
               | ExOpenAI.Components.CreateSubagentCallItemResource.t())
              | ExOpenAI.Components.SendSubagentInputCallItemResource.t())
             | ExOpenAI.Components.ResumeSubagentCallItemResource.t())
            | ExOpenAI.Components.WaitForSubagentsCallItemResource.t())
           | ExOpenAI.Components.InterruptSubagentCallItemResource.t())
          | ExOpenAI.Components.CloseSubagentCallItemResource.t()
  @type input() ::
          ((((((((((((ExOpenAI.Components.AssistantMessageItemResource.input()
                      | ExOpenAI.Components.ReasoningItemResource.input())
                     | ExOpenAI.Components.FunctionCallItemResource.input())
                    | ExOpenAI.Components.McpCallItemResource.input())
                   | ExOpenAI.Components.ComputerUseCallItemResource.input())
                  | ExOpenAI.Components.BrowserAuthenticationRequestItemResource.input())
                 | ExOpenAI.Components.WebSearchCallItemResource.input())
                | ExOpenAI.Components.CommandExecutionItemResource.input())
               | ExOpenAI.Components.CreateSubagentCallItemResource.input())
              | ExOpenAI.Components.SendSubagentInputCallItemResource.input())
             | ExOpenAI.Components.ResumeSubagentCallItemResource.input())
            | ExOpenAI.Components.WaitForSubagentsCallItemResource.input())
           | ExOpenAI.Components.InterruptSubagentCallItemResource.input())
          | ExOpenAI.Components.CloseSubagentCallItemResource.input()
end
