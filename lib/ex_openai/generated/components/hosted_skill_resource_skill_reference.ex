defmodule ExOpenAI.Components.HostedSkillResourceSkillReference do
  use ExOpenAI.Jason

  @moduledoc """
  A skill installed from the Skills API.

  ## Fields

  * `:description` - **required** - `String.t()`
    The installed skill description.
    Constraints: minLength: 0

  * `:name` - **required** - `String.t()`
    The installed skill name.
    Constraints: minLength: 0

  * `:skill_id` - **required** - `String.t()`
    The referenced skill ID.
    Constraints: minLength: 0

  * `:type` - **required** - `:skill_reference`
    The type of the object. Always `skill_reference`.
    Allowed values: `"skill_reference"`
    Default: `"skill_reference"`

  * `:version` - **required** - `String.t()`
    The concrete skill version installed for this session.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          description: String.t(),
          name: String.t(),
          skill_id: String.t(),
          type: :skill_reference,
          version: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:description) => String.t(),
              required(:name) => String.t(),
              required(:skill_id) => String.t(),
              required(:type) => :skill_reference | String.t(),
              required(:version) => String.t()
            }
  defstruct [:description, :name, :skill_id, :type, :version]
end
