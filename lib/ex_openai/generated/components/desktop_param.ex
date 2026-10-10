defmodule ExOpenAI.Components.DesktopParam do
  use ExOpenAI.Jason

  @moduledoc """
  Desktop configuration for an OpenAI-hosted environment.

  ## Fields

  * `:enabled` - **required** - `boolean()`
    Whether to provision the desktop and its browser proxy.
  """
  @type t() :: %{__struct__: __MODULE__, enabled: boolean()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:enabled) => boolean()}
  defstruct [:enabled]
end
