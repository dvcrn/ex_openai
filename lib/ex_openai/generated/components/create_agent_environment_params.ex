defmodule ExOpenAI.Components.CreateAgentEnvironmentParams do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters for creating an execution environment before its sessions.

  ## Fields

  * `:environment` - **required** - `ExOpenAI.Components.CreateEnvironmentParam.t()`
    The required hosting type and its configuration.

  * `:vault_ids` - **optional** - `list(String.t()) | nil`
    The IDs of up to 10 vaults made available to an OpenAI-hosted environment.
    Constraints: minItems: 0, maxItems: 10
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment: ExOpenAI.Components.CreateEnvironmentParam.t(),
          vault_ids: list(String.t()) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:environment) => ExOpenAI.Components.CreateEnvironmentParam.input(),
              optional(:vault_ids) => list(String.t()) | nil
            }
  defstruct [:environment, :vault_ids]
end
