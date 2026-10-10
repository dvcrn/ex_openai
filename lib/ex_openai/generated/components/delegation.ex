defmodule :"Elixir.ExOpenAI.Components.delegation" do
  @moduledoc """
  Module for representing the OpenAI schema delegation.

  ## Type

  `ExOpenAI.Components.LiveClientDelegationParam.t() | ExOpenAI.Components.LiveResponsesDelegationParam.t() | nil`
  """
  @type t() ::
          (ExOpenAI.Components.LiveClientDelegationParam.t()
           | ExOpenAI.Components.LiveResponsesDelegationParam.t())
          | nil
  @type input() ::
          (ExOpenAI.Components.LiveClientDelegationParam.input()
           | ExOpenAI.Components.LiveResponsesDelegationParam.input())
          | nil
end
