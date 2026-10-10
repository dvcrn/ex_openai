defmodule ExOpenAI.Components.BetaServiceTierResponses do
  @moduledoc """
  Module for representing the OpenAI schema BetaServiceTierResponses.

  ## Type

  `:auto | :default | :flex | :scale | :priority | :fast | :ultrafast | nil`
  """
  @type t() ::
          ((((((:auto | :default) | :flex) | :scale) | :priority) | :fast) | :ultrafast) | nil
  @type input() ::
          (((((((:auto | :default) | :flex) | :scale) | :priority) | :fast) | :ultrafast)
           | String.t())
          | nil
end
