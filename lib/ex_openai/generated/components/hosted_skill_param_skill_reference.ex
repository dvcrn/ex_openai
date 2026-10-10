defmodule ExOpenAI.Components.HostedSkillParamSkillReference do
  use ExOpenAI.Jason

  @moduledoc """
  References a skill uploaded through the Skills API.

  ## Fields

  * `:skill_id` - **required** - `String.t()`
    The ID of the skill created through `/v1/skills`.
    Constraints: minLength: 1, maxLength: 64

  * `:type` - **required** - `:skill_reference`
    The type of the object. Always `skill_reference`.
    Allowed values: `"skill_reference"`
    Default: `"skill_reference"`

  * `:version` - **optional** - `String.t() | nil`
    The skill version, a positive integer or `latest`; omission selects the default.
    Constraints: minLength: 0, maxLength: 1048576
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
              optional(:version) => String.t() | nil
            }
  defstruct [:skill_id, :type, :version]
end
