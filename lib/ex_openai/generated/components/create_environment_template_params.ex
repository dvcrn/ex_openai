defmodule ExOpenAI.Components.CreateEnvironmentTemplateParams do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters for creating a reusable, project-scoped OpenAI-hosted environment template.

  ## Fields

  * `:capability_directories` - **optional** - `list(String.t()) | nil`
    Directories that contain capabilities exposed to the agent. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 16384

  * `:desktop` - **optional** - `ExOpenAI.Components.DesktopParam.t() | nil`
    Desktop provisioning. Omission or null inherits the template setting, or defaults to disabled.

  * `:env` - **optional** - `map() | nil`
    Environment variables made available to the agent.

  * `:files` - **optional** - `list(ExOpenAI.Components.HostedEnvironmentFileParam.t()) | nil`
    Files available before the agent starts. Defaults to an empty list.
    Constraints: minItems: 0, maxItems: 50

  * `:name` - **optional** - `String.t() | nil`
    An optional human-readable display name for the template.
    Constraints: minLength: 1, maxLength: 256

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
  """
  @type t() :: %{
          __struct__: __MODULE__,
          capability_directories: list(String.t()) | nil,
          desktop: (ExOpenAI.Components.DesktopParam.t() | nil) | nil,
          env: map() | nil,
          files: list(ExOpenAI.Components.HostedEnvironmentFileParam.t()) | nil,
          name: String.t() | nil,
          network: (ExOpenAI.Components.NetworkPolicyParam.t() | nil) | nil,
          packages: (ExOpenAI.Components.EnvironmentPackagesParam.t() | nil) | nil,
          plugins: list(ExOpenAI.Components.HostedPluginParam.t()) | nil,
          setup_commands: list(ExOpenAI.Components.SetupCommandParam.t()) | nil,
          skills: list(ExOpenAI.Components.HostedSkillParam.t()) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:capability_directories) => list(String.t()) | nil,
              optional(:desktop) => ExOpenAI.Components.DesktopParam.input() | nil,
              optional(:env) => map() | nil,
              optional(:files) =>
                list(ExOpenAI.Components.HostedEnvironmentFileParam.input()) | nil,
              optional(:name) => String.t() | nil,
              optional(:network) => ExOpenAI.Components.NetworkPolicyParam.input() | nil,
              optional(:packages) => ExOpenAI.Components.EnvironmentPackagesParam.input() | nil,
              optional(:plugins) => list(ExOpenAI.Components.HostedPluginParam.input()) | nil,
              optional(:setup_commands) =>
                list(ExOpenAI.Components.SetupCommandParam.input()) | nil,
              optional(:skills) => list(ExOpenAI.Components.HostedSkillParam.input()) | nil
            }
  defstruct [
    :capability_directories,
    :desktop,
    :env,
    :files,
    :name,
    :network,
    :packages,
    :plugins,
    :setup_commands,
    :skills
  ]
end
