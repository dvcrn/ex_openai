defmodule ExOpenAI.Components.EnvironmentParamOpenaiHosted do
  use ExOpenAI.Jason

  @moduledoc """
  An existing OpenAI-hosted environment or new inline/template-based hosted configuration.

  ## Fields

  * `:capability_directories` - **optional** - `list(String.t()) | nil`
    Directories that contain capabilities exposed to the agent. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 16384

  * `:container_size` - **optional** - `ExOpenAI.Components.ContainerSizeParam.t()`
    The hosted container size. Omission selects the medium tier.

  * `:desktop` - **optional** - `ExOpenAI.Components.DesktopParam.t() | nil`
    Desktop provisioning. Omission or null inherits the template setting, or defaults to disabled.

  * `:env` - **optional** - `map() | nil`
    Environment variables made available to the agent.

  * `:environment_id` - **optional** - `String.t()`
    An existing prewarmed environment. Cannot be combined with a template or inline configuration.
    Constraints: minLength: 9, maxLength: 256

  * `:environment_template_id` - **optional** - `String.t()`
    A reusable hosted template applied before inline session configuration. Omitted fields inherit the template; network overrides cannot broaden its policy.
    Constraints: minLength: 0, maxLength: 64

  * `:files` - **optional** - `list(ExOpenAI.Components.HostedEnvironmentFileParam.t()) | nil`
    Files available before the agent starts. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 50

  * `:network` - **optional** - `ExOpenAI.Components.NetworkPolicyParam.t() | nil`
    Network access policy for the environment. If omitted, the API version determines whether network access is enabled or disabled.

  * `:packages` - **optional** - `ExOpenAI.Components.EnvironmentPackagesParam.t() | nil`
    Packages to install in the environment. Defaults to empty package lists.

  * `:plugins` - **optional** - `list(ExOpenAI.Components.HostedPluginParam.t()) | nil`
    Plugins provided as inline ZIP archives. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 32

  * `:setup_commands` - **optional** - `list(ExOpenAI.Components.SetupCommandParam.t()) | nil`
    Ordered, confidential setup commands. Command bodies are never returned.
    Constraints: minItems: 0, maxItems: 16

  * `:skills` - **optional** - `list(ExOpenAI.Components.HostedSkillParam.t()) | nil`
    Skills referenced by ID or provided as inline ZIP archives. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 200

  * `:type` - **required** - `:openai_hosted`
    The type of the object. Always `openai_hosted`.
    Allowed values: `"openai_hosted"`
    Default: `"openai_hosted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          capability_directories: list(String.t()) | nil,
          container_size: ExOpenAI.Components.ContainerSizeParam.t() | nil,
          desktop: (ExOpenAI.Components.DesktopParam.t() | nil) | nil,
          env: map() | nil,
          environment_id: String.t() | nil,
          environment_template_id: String.t() | nil,
          files: list(ExOpenAI.Components.HostedEnvironmentFileParam.t()) | nil,
          network: (ExOpenAI.Components.NetworkPolicyParam.t() | nil) | nil,
          packages: (ExOpenAI.Components.EnvironmentPackagesParam.t() | nil) | nil,
          plugins: list(ExOpenAI.Components.HostedPluginParam.t()) | nil,
          setup_commands: list(ExOpenAI.Components.SetupCommandParam.t()) | nil,
          skills: list(ExOpenAI.Components.HostedSkillParam.t()) | nil,
          type: :openai_hosted
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:capability_directories) => list(String.t()) | nil,
              optional(:container_size) => ExOpenAI.Components.ContainerSizeParam.input(),
              optional(:desktop) => ExOpenAI.Components.DesktopParam.input() | nil,
              optional(:env) => map() | nil,
              optional(:environment_id) => String.t(),
              optional(:environment_template_id) => String.t(),
              optional(:files) =>
                list(ExOpenAI.Components.HostedEnvironmentFileParam.input()) | nil,
              optional(:network) => ExOpenAI.Components.NetworkPolicyParam.input() | nil,
              optional(:packages) => ExOpenAI.Components.EnvironmentPackagesParam.input() | nil,
              optional(:plugins) => list(ExOpenAI.Components.HostedPluginParam.input()) | nil,
              optional(:setup_commands) =>
                list(ExOpenAI.Components.SetupCommandParam.input()) | nil,
              optional(:skills) => list(ExOpenAI.Components.HostedSkillParam.input()) | nil,
              required(:type) => :openai_hosted | String.t()
            }
  defstruct [
    :capability_directories,
    :container_size,
    :desktop,
    :env,
    :environment_id,
    :environment_template_id,
    :files,
    :network,
    :packages,
    :plugins,
    :setup_commands,
    :skills,
    :type
  ]
end
