defmodule ExOpenAI.Components.SafetyAlertErrorType do
  @moduledoc """
  Module for representing the OpenAI schema SafetyAlertErrorType.

  ## Type

  `:potentially_unintended_data_transfer | :potentially_unintended_data_access | :potentially_unintended_destructive_activity | :other`

  ## Allowed Values

  `"potentially_unintended_data_transfer"`, `"potentially_unintended_data_access"`, `"potentially_unintended_destructive_activity"`, `"other"`
  """
  @type t() ::
          ((:potentially_unintended_data_transfer | :potentially_unintended_data_access)
           | :potentially_unintended_destructive_activity)
          | :other
  @type input() ::
          (((:potentially_unintended_data_transfer | :potentially_unintended_data_access)
            | :potentially_unintended_destructive_activity)
           | :other)
          | String.t()
end
