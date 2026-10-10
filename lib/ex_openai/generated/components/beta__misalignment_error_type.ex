defmodule ExOpenAI.Components.Beta_MisalignmentErrorType do
  @moduledoc """
  Module for representing the OpenAI schema Beta_MisalignmentErrorType.

  ## Type

  `String.t() | :potentially_unintended_data_transfer | :potentially_unintended_data_access | :potentially_unintended_destructive_activity | :other`
  """
  @type t() ::
          String.t()
          | ((:potentially_unintended_data_transfer | :potentially_unintended_data_access)
             | :potentially_unintended_destructive_activity)
          | :other
  @type input() ::
          String.t()
          | (((:potentially_unintended_data_transfer | :potentially_unintended_data_access)
              | :potentially_unintended_destructive_activity)
             | :other)
          | String.t()
end
