defmodule ExOpenAI.Components.ParallelToolCalls do
  @moduledoc """
  Whether to enable [parallel function calling](https://developers.openai.com/api/docs/guides/function-calling#parallel-function-calling) during tool use.

  ## Type

  `boolean()`
  """
  @type t() :: boolean()
  @type input() :: boolean()
end
