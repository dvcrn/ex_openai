defmodule ExOpenAI.Components.PromptCacheDiagnostics do
  @moduledoc """
  Prompt cache diagnostics requested for this response.

  ## Type

  `ExOpenAI.Components.PromptCacheMissDiagnosticsBody.t() | ExOpenAI.Components.PromptCacheHitDiagnosticsBody.t() | ExOpenAI.Components.PromptCacheComparisonResponseNotFoundDiagnosticsBody.t() | ExOpenAI.Components.PromptCacheUnavailableDiagnosticsBody.t()`
  """
  @type t() ::
          ((ExOpenAI.Components.PromptCacheMissDiagnosticsBody.t()
            | ExOpenAI.Components.PromptCacheHitDiagnosticsBody.t())
           | ExOpenAI.Components.PromptCacheComparisonResponseNotFoundDiagnosticsBody.t())
          | ExOpenAI.Components.PromptCacheUnavailableDiagnosticsBody.t()
  @type input() ::
          ((ExOpenAI.Components.PromptCacheMissDiagnosticsBody.input()
            | ExOpenAI.Components.PromptCacheHitDiagnosticsBody.input())
           | ExOpenAI.Components.PromptCacheComparisonResponseNotFoundDiagnosticsBody.input())
          | ExOpenAI.Components.PromptCacheUnavailableDiagnosticsBody.input()
end
