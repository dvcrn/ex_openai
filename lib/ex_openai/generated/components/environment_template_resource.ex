defmodule ExOpenAI.Components.EnvironmentTemplateResource do
  use ExOpenAI.Jason

  @moduledoc """
  Reusable configuration that provisions a fresh OpenAI-hosted environment for each session.

  ## Fields

  * `:capability_directories` - **required** - `list(String.t())`
    Directories that expose capabilities to the agent.
    Constraints: minItems: 0, maxItems: 2000

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the template was created.
    Format: `int64`

  * `:desktop` - **required** - `ExOpenAI.Components.DesktopResource.t()`
    Desktop configuration for each OpenAI-hosted environment.

  * `:files` - **required** - `list(ExOpenAI.Components.HostedTemplateFileResource.t())`
    Safe file metadata, excluding contents and session-scoped file IDs.
    Constraints: minItems: 0, maxItems: 50

  * `:id` - **required** - `String.t()`
    The ID of the reusable environment template.
    Constraints: minLength: 0

  * `:name` - **required** - `String.t() | nil`
    An optional human-readable display name for the template.
    Constraints: minLength: 0

  * `:network` - **required** - `ExOpenAI.Components.NetworkPolicyResource.t()`
    Runtime network access for each OpenAI-hosted environment.

  * `:object` - **required** - `:"agent.environment.template"`
    The object type. Always `agent.environment.template`.
    Allowed values: `"agent.environment.template"`
    Default: `"agent.environment.template"`

  * `:packages` - **required** - `ExOpenAI.Components.EnvironmentPackagesResource.t()`
    Packages installed in each fresh OpenAI-hosted environment.

  * `:plugins` - **required** - `list(ExOpenAI.Components.HostedPluginResource.t())`
    Safe plugin metadata, excluding inline archive contents.
    Constraints: minItems: 0, maxItems: 32

  * `:skills` - **required** - `list(ExOpenAI.Components.HostedTemplateSkillResource.t())`
    Safe skill metadata, preserving unresolved version selectors.
    Constraints: minItems: 0, maxItems: 200

  * `:updated_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the template was last updated.
    Format: `int64`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          capability_directories: list(String.t()),
          created_at: integer(),
          desktop: ExOpenAI.Components.DesktopResource.t(),
          files: list(ExOpenAI.Components.HostedTemplateFileResource.t()),
          id: String.t(),
          name: String.t() | nil,
          network: ExOpenAI.Components.NetworkPolicyResource.t(),
          object: :"agent.environment.template",
          packages: ExOpenAI.Components.EnvironmentPackagesResource.t(),
          plugins: list(ExOpenAI.Components.HostedPluginResource.t()),
          skills: list(ExOpenAI.Components.HostedTemplateSkillResource.t()),
          updated_at: integer()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:capability_directories) => list(String.t()),
              required(:created_at) => integer(),
              required(:desktop) => ExOpenAI.Components.DesktopResource.input(),
              required(:files) => list(ExOpenAI.Components.HostedTemplateFileResource.input()),
              required(:id) => String.t(),
              required(:name) => String.t() | nil,
              required(:network) => ExOpenAI.Components.NetworkPolicyResource.input(),
              required(:object) => :"agent.environment.template" | String.t(),
              required(:packages) => ExOpenAI.Components.EnvironmentPackagesResource.input(),
              required(:plugins) => list(ExOpenAI.Components.HostedPluginResource.input()),
              required(:skills) => list(ExOpenAI.Components.HostedTemplateSkillResource.input()),
              required(:updated_at) => integer()
            }
  defstruct [
    :capability_directories,
    :created_at,
    :desktop,
    :files,
    :id,
    :name,
    :network,
    :object,
    :packages,
    :plugins,
    :skills,
    :updated_at
  ]
end
