defmodule ExOpenAI.Components.DesktopResource do
  use ExOpenAI.Jason

  @moduledoc """
  The effective desktop configuration for an OpenAI-hosted environment.

  ## Fields

  * `:enabled` - **required** - `boolean()`
    Whether the environment provisions a desktop and browser proxy.
  """
  @type t() :: %{__struct__: __MODULE__, enabled: boolean()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:enabled) => boolean()}
  defstruct [:enabled]
end
