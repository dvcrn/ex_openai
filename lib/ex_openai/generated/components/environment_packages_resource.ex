defmodule ExOpenAI.Components.EnvironmentPackagesResource do
  use ExOpenAI.Jason

  @moduledoc """
  Packages installed in an OpenAI-hosted environment.

  ## Fields

  * `:npm` - **required** - `list(String.t())`
    npm packages installed globally in the environment.
    Constraints: minItems: 0, maxItems: 16384

  * `:python` - **required** - `list(String.t())`
    Python packages installed in the environment.
    Constraints: minItems: 0, maxItems: 16384

  * `:system` - **required** - `list(String.t())`
    System packages installed in the environment.
    Constraints: minItems: 0, maxItems: 16384
  """
  @type t() :: %{
          __struct__: __MODULE__,
          npm: list(String.t()),
          python: list(String.t()),
          system: list(String.t())
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:npm) => list(String.t()),
              required(:python) => list(String.t()),
              required(:system) => list(String.t())
            }
  defstruct [:npm, :python, :system]
end
