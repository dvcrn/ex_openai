defmodule ExOpenAI.Components.UpdateEnvironmentTemplateParams do
  use ExOpenAI.Jason

  @moduledoc """
  Fields to replace on an existing reusable OpenAI-hosted environment template.

  ## Fields

  * `:capability_directories` - **optional** - `list(String.t()) | nil`
    Directories that expose capabilities to the agent.
    Constraints: minItems: 0, maxItems: 16384

  * `:desktop` - **optional** - `ExOpenAI.Components.DesktopParam.t() | nil`
    Replacement desktop configuration, or null to disable the desktop.

  * `:env` - **optional** - `map() | nil`
    Replacement confidential environment values.

  * `:files` - **optional** - `list(ExOpenAI.Components.HostedEnvironmentFileParam.t()) | nil`
    Replacement file configuration materialized for each new session.
    Constraints: minItems: 0, maxItems: 50

  * `:name` - **optional** - `String.t() | nil`
    A replacement human-readable display name, or `null` to clear the name.
    Constraints: minLength: 1, maxLength: 256

  * `:network` - **optional** - `ExOpenAI.Components.NetworkPolicyParam.t() | nil`
    Network access available after setup completes. Omit to preserve the current policy, or pass `null` to reset to the default policy.

  * `:packages` - **optional** - `ExOpenAI.Components.EnvironmentPackagesParam.t() | nil`
    Packages installed before the runtime network policy applies.

  * `:plugins` - **optional** - `list(ExOpenAI.Components.HostedPluginParam.t()) | nil`
    Replacement plugin configuration installed for each new session.
    Constraints: minItems: 0, maxItems: 32

  * `:setup_commands` - **optional** - `list(ExOpenAI.Components.SetupCommandParam.t()) | nil`
    Replacement confidential setup commands, never included in returned resources.
    Constraints: minItems: 0, maxItems: 16

  * `:skills` - **optional** - `list(ExOpenAI.Components.HostedSkillParam.t()) | nil`
    Replacement skill configuration installed for each new session.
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
