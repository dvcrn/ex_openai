defmodule ExOpenAI.Components.ServiceTierResponses do
  @moduledoc """
  Module for representing the OpenAI schema ServiceTierResponses.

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
