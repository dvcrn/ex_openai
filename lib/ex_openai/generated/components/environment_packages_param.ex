defmodule ExOpenAI.Components.EnvironmentPackagesParam do
  use ExOpenAI.Jason

  @moduledoc """
  Packages to install in an OpenAI-hosted environment.

  ## Fields

  * `:npm` - **optional** - `list(String.t()) | nil`
    npm packages to install globally. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 16384

  * `:python` - **optional** - `list(String.t()) | nil`
    Python packages to install. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 16384

  * `:system` - **optional** - `list(String.t()) | nil`
    System packages to install. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 16384
  """
  @type t() :: %{
          __struct__: __MODULE__,
          npm: list(String.t()) | nil,
          python: list(String.t()) | nil,
          system: list(String.t()) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:npm) => list(String.t()) | nil,
              optional(:python) => list(String.t()) | nil,
              optional(:system) => list(String.t()) | nil
            }
  defstruct [:npm, :python, :system]
end
