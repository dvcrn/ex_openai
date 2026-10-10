defmodule ExOpenAI.Components.DecisionsUsageGroupBy do
  @moduledoc """
  Module for representing the OpenAI schema DecisionsUsageGroupBy.

  ## Type

  `:project_id | :user_id | :api_key_id | :model | :batch | :service_tier | :api_source`

  ## Allowed Values

  `"project_id"`, `"user_id"`, `"api_key_id"`, `"model"`, `"batch"`, `"service_tier"`, `"api_source"`
  """
  @type t() ::
          (((((:project_id | :user_id) | :api_key_id) | :model) | :batch) | :service_tier)
          | :api_source
  @type input() ::
          ((((((:project_id | :user_id) | :api_key_id) | :model) | :batch) | :service_tier)
           | :api_source)
          | String.t()
end
