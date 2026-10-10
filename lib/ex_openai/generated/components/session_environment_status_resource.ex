defmodule ExOpenAI.Components.SessionEnvironmentStatusResource do
  @moduledoc """
  The connection status of a session environment.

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
