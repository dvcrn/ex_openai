defmodule ExOpenAI.Components.CreateSessionInputParam do
  @moduledoc """
  Initial input submitted when creating a session.

  ## Type

  `String.t() | list(ExOpenAI.Components.InputMessageParam.t())`
  """
  @type t() :: String.t() | list(ExOpenAI.Components.InputMessageParam.t())
  @type input() :: String.t() | list(ExOpenAI.Components.InputMessageParam.input())
end
