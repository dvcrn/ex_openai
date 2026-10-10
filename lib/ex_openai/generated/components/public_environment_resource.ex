defmodule ExOpenAI.Components.PublicEnvironmentResource do
  use ExOpenAI.Jason

  @moduledoc """
  Safe metadata for a first-class execution environment.

  ## Fields

  * `:files` - **required** - `list(ExOpenAI.Components.HostedEnvironmentFileResource.t())`
    Files installed in the environment, without their contents.
    Constraints: minItems: 0, maxItems: 2000

  * `:id` - **required** - `String.t()`
    The ID of the environment.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.environment"`
    The object type. Always `agent.environment`.
    Allowed values: `"agent.environment"`
    Default: `"agent.environment"`

  * `:plugins` - **required** - `list(ExOpenAI.Components.HostedPluginResource.t())`
    Plugins installed in the environment, without their archive contents.
    Constraints: minItems: 0, maxItems: 2000

  * `:skills` - **required** - `list(ExOpenAI.Components.HostedSkillResource.t())`
    Skills installed in the environment, without their archive contents.
    Constraints: minItems: 0, maxItems: 2000

  * `:status` - **required** - `ExOpenAI.Components.EnvironmentStatusResource.t()`
    The current environment connection status.

  * `:type` - **required** - `ExOpenAI.Components.EnvironmentTypeResource.t()`
    Whether the environment is hosted by OpenAI or by the application.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          files: list(ExOpenAI.Components.HostedEnvironmentFileResource.t()),
          id: String.t(),
          object: :"agent.environment",
          plugins: list(ExOpenAI.Components.HostedPluginResource.t()),
          skills: list(ExOpenAI.Components.HostedSkillResource.t()),
          status: ExOpenAI.Components.EnvironmentStatusResource.t(),
          type: ExOpenAI.Components.EnvironmentTypeResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:files) => list(ExOpenAI.Components.HostedEnvironmentFileResource.input()),
              required(:id) => String.t(),
              required(:object) => :"agent.environment" | String.t(),
              required(:plugins) => list(ExOpenAI.Components.HostedPluginResource.input()),
              required(:skills) => list(ExOpenAI.Components.HostedSkillResource.input()),
              required(:status) => ExOpenAI.Components.EnvironmentStatusResource.input(),
              required(:type) => ExOpenAI.Components.EnvironmentTypeResource.input()
            }
  defstruct [:files, :id, :object, :plugins, :skills, :status, :type]
end
