defmodule ExOpenAI.Components.VaultStatusParam do
  @moduledoc """
  Whether a vault or credential is active or archived.

  ## Type

  `:active | :archived`

  ## Allowed Values

  `"active"`, `"archived"`
  """
  @type t() :: :active | :archived
  @type input() :: (:active | :archived) | String.t()
end
