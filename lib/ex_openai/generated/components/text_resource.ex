defmodule ExOpenAI.Components.TextResource do
  use ExOpenAI.Jason

  @moduledoc """
  The text configuration used by an agent.

  ## Fields

  * `:format` - **required** - `ExOpenAI.Components.TextFormatResource.t()`
    The effective output format. Defaults to ordinary text.

  * `:verbosity` - **required** - `ExOpenAI.Components.VerbosityResource.t()`
    The amount of text produced by the agent. Defaults to `medium`.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          format: ExOpenAI.Components.TextFormatResource.t(),
          verbosity: ExOpenAI.Components.VerbosityResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:format) => ExOpenAI.Components.TextFormatResource.input(),
              required(:verbosity) => ExOpenAI.Components.VerbosityResource.input()
            }
  defstruct [:format, :verbosity]
end
