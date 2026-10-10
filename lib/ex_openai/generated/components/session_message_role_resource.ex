defmodule ExOpenAI.Components.SessionMessageRoleResource do
  @moduledoc """
  The author of a session message.

  ## Type

  `:user | :assistant`

  ## Allowed Values

  `"user"`, `"assistant"`
  """
  @type t() :: :user | :assistant
  @type input() :: (:user | :assistant) | String.t()
end
