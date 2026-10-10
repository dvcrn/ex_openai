defmodule ExOpenAI.Components.VaultStatusFilterParam do
  @moduledoc """
  One or more lifecycle statuses to include when listing vaults or credentials.

  ## Type

  `ExOpenAI.Components.VaultStatusParam.t() | list(ExOpenAI.Components.VaultStatusParam.t())`
  """
  @type t() ::
          ExOpenAI.Components.VaultStatusParam.t()
          | list(ExOpenAI.Components.VaultStatusParam.t())
  @type input() ::
          ExOpenAI.Components.VaultStatusParam.input()
          | list(ExOpenAI.Components.VaultStatusParam.input())
end
