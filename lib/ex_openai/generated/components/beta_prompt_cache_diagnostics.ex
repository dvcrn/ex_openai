defmodule ExOpenAI.Components.BetaPromptCacheDiagnostics do
  @moduledoc """
  Prompt cache diagnostics requested for this response.

  ## Type

  `ExOpenAI.Components.BetaPromptCacheMissDiagnosticsBody.t() | ExOpenAI.Components.BetaPromptCacheHitDiagnosticsBody.t() | ExOpenAI.Components.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.t() | ExOpenAI.Components.BetaPromptCacheUnavailableDiagnosticsBody.t()`
  """
  @type t() ::
          ((ExOpenAI.Components.BetaPromptCacheMissDiagnosticsBody.t()
            | ExOpenAI.Components.BetaPromptCacheHitDiagnosticsBody.t())
           | ExOpenAI.Components.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.t())
          | ExOpenAI.Components.BetaPromptCacheUnavailableDiagnosticsBody.t()
  @type input() ::
          ((ExOpenAI.Components.BetaPromptCacheMissDiagnosticsBody.input()
            | ExOpenAI.Components.BetaPromptCacheHitDiagnosticsBody.input())
           | ExOpenAI.Components.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.input())
          | ExOpenAI.Components.BetaPromptCacheUnavailableDiagnosticsBody.input()
end
