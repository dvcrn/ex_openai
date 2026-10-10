defmodule ExOpenAI.Components.HostedTemplateSkillResourceInline do
  use ExOpenAI.Jason

  @moduledoc """
  Safe metadata for an inline skill archive.

  ## Fields

  * `:description` - **required** - `String.t()`
    The skill description declared in `SKILL.md`.
    Constraints: minLength: 0

  * `:name` - **required** - `String.t()`
    The skill name declared in `SKILL.md`.
    Constraints: minLength: 0

  * `:type` - **required** - `:inline`
    The type of the object. Always `inline`.
    Allowed values: `"inline"`
    Default: `"inline"`
  """
  @type t() :: %{__struct__: __MODULE__, description: String.t(), name: String.t(), type: :inline}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:description) => String.t(),
              required(:name) => String.t(),
              required(:type) => :inline | String.t()
            }
  defstruct [:description, :name, :type]
end
