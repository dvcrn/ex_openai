defmodule ExOpenAI.Components.EnvironmentStatusResource do
  @moduledoc """
  The public lifecycle status of an execution environment.

  ## Type

  `:pending | :ready | :connected | :disconnected | :suspended | :expired | :failed`

  ## Allowed Values

  `"pending"`, `"ready"`, `"connected"`, `"disconnected"`, `"suspended"`, `"expired"`, `"failed"`
  """
  @type t() ::
          (((((:pending | :ready) | :connected) | :disconnected) | :suspended) | :expired)
          | :failed
  @type input() ::
          ((((((:pending | :ready) | :connected) | :disconnected) | :suspended) | :expired)
           | :failed)
          | String.t()
end
