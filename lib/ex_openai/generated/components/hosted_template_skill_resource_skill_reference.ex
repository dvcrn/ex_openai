defmodule ExOpenAI.Components.HostedTemplateSkillResourceSkillReference do
  use ExOpenAI.Jason

  @moduledoc """
  A skill resolved afresh from the Skills API whenever a session starts.

  ## Fields

  * `:skill_id` - **required** - `String.t()`
    The referenced skill ID.
    Constraints: minLength: 0

  * `:type` - **required** - `:skill_reference`
    The type of the object. Always `skill_reference`.
    Allowed values: `"skill_reference"`
    Default: `"skill_reference"`

  * `:version` - **required** - `String.t() | nil`
    The requested version selector, including `latest`.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          skill_id: String.t(),
          type: :skill_reference,
          version: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:skill_id) => String.t(),
              required(:type) => :skill_reference | String.t(),
              required(:version) => String.t() | nil
            }
  defstruct [:skill_id, :type, :version]
end
