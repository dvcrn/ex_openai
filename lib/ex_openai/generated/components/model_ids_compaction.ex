defmodule ExOpenAI.Components.ModelIdsCompaction do
  @moduledoc """
  Model ID used to generate the response, like `gpt-6-astra`. OpenAI offers a wide range of models with different capabilities, performance characteristics, and price points. Refer to the [model guide](https://developers.openai.com/api/docs/models) to browse and compare available models.

  ## Type

  `ExOpenAI.Components.ModelIdsResponses.t() | String.t() | nil`
  """
  @type t() :: (ExOpenAI.Components.ModelIdsResponses.t() | String.t()) | nil
  @type input() :: (ExOpenAI.Components.ModelIdsResponses.input() | String.t()) | nil
end
