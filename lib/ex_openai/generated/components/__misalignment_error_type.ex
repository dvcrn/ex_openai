defmodule :"Elixir.ExOpenAI.Components._MisalignmentErrorType" do
  @moduledoc """
  Module for representing the OpenAI schema _MisalignmentErrorType.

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
