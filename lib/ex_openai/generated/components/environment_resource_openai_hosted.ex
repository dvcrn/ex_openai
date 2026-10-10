defmodule ExOpenAI.Components.EnvironmentResourceOpenaiHosted do
  use ExOpenAI.Jason

  @moduledoc """
  An environment hosted by OpenAI.

  ## Fields

  * `:capability_directories` - **required** - `list(String.t())`
    Directories that contain capabilities exposed to the agent.
    Constraints: minItems: 0, maxItems: 2000

  * `:container_size` - **optional** - `ExOpenAI.Components.ContainerSizeResource.t() | nil`
    The effective CPU and memory tier, or null when unknown or outside the public tiers.

  * `:desktop` - **required** - `ExOpenAI.Components.DesktopResource.t()`
    The effective desktop configuration.

  * `:files` - **required** - `list(ExOpenAI.Components.HostedEnvironmentFileResource.t())`
    Files available in the environment, excluding their contents.
    Constraints: minItems: 0, maxItems: 50

  * `:id` - **required** - `String.t()`
    The public ID of the environment.
    Constraints: minLength: 0

  * `:network` - **required** - `ExOpenAI.Components.NetworkPolicyResource.t()`
    The effective network access policy for the environment.

  * `:packages` - **required** - `ExOpenAI.Components.EnvironmentPackagesResource.t()`
    Packages installed in the environment.

  * `:plugins` - **required** - `list(ExOpenAI.Components.HostedPluginResource.t())`
    Plugins installed in the environment, excluding their archive contents.
    Constraints: minItems: 0, maxItems: 2000

  * `:skills` - **required** - `list(ExOpenAI.Components.HostedSkillResource.t())`
    Skills installed in the environment, excluding their archive contents.
    Constraints: minItems: 0, maxItems: 2000

  * `:type` - **required** - `:openai_hosted`
    The type of the object. Always `openai_hosted`.
    Allowed values: `"openai_hosted"`
    Default: `"openai_hosted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          capability_directories: list(String.t()),
          container_size: (ExOpenAI.Components.ContainerSizeResource.t() | nil) | nil,
          desktop: ExOpenAI.Components.DesktopResource.t(),
          files: list(ExOpenAI.Components.HostedEnvironmentFileResource.t()),
          id: String.t(),
          network: ExOpenAI.Components.NetworkPolicyResource.t(),
          packages: ExOpenAI.Components.EnvironmentPackagesResource.t(),
          plugins: list(ExOpenAI.Components.HostedPluginResource.t()),
          skills: list(ExOpenAI.Components.HostedSkillResource.t()),
          type: :openai_hosted
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:capability_directories) => list(String.t()),
              optional(:container_size) =>
                ExOpenAI.Components.ContainerSizeResource.input() | nil,
              required(:desktop) => ExOpenAI.Components.DesktopResource.input(),
              required(:files) => list(ExOpenAI.Components.HostedEnvironmentFileResource.input()),
              required(:id) => String.t(),
              required(:network) => ExOpenAI.Components.NetworkPolicyResource.input(),
              required(:packages) => ExOpenAI.Components.EnvironmentPackagesResource.input(),
              required(:plugins) => list(ExOpenAI.Components.HostedPluginResource.input()),
              required(:skills) => list(ExOpenAI.Components.HostedSkillResource.input()),
              required(:type) => :openai_hosted | String.t()
            }
  defstruct [
    :capability_directories,
    :container_size,
    :desktop,
    :files,
    :id,
    :network,
    :packages,
    :plugins,
    :skills,
    :type
  ]
end
