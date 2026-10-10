defmodule ExOpenAI.Components.BetaCacheMissReasonTypeEnum do
  @moduledoc """
  Module for representing the OpenAI schema BetaCacheMissReasonTypeEnum.

  ## Type

  `:model_changed | :prompt_cache_key_changed | :tools_changed | :text_format_changed | :reasoning_effort_changed | :verbosity_changed | :context_compacted | :input_changed | :service_tier_changed`

  ## Allowed Values

  `"model_changed"`, `"prompt_cache_key_changed"`, `"tools_changed"`, `"text_format_changed"`, `"reasoning_effort_changed"`, `"verbosity_changed"`, `"context_compacted"`, `"input_changed"`, `"service_tier_changed"`
  """
  @type t() ::
          (((((((:model_changed | :prompt_cache_key_changed) | :tools_changed)
               | :text_format_changed)
              | :reasoning_effort_changed)
             | :verbosity_changed)
            | :context_compacted)
           | :input_changed)
          | :service_tier_changed
  @type input() ::
          ((((((((:model_changed | :prompt_cache_key_changed) | :tools_changed)
                | :text_format_changed)
               | :reasoning_effort_changed)
              | :verbosity_changed)
             | :context_compacted)
            | :input_changed)
           | :service_tier_changed)
          | String.t()
end
