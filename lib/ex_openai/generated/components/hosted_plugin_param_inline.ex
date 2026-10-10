defmodule ExOpenAI.Components.HostedPluginParamInline do
  use ExOpenAI.Jason

  @moduledoc """
  Supplies a plugin ZIP directly in the session request.

  ## Fields

  * `:description` - **required** - `String.t()`
    The plugin description declared in `.codex-plugin/plugin.json`.
    Constraints: minLength: 0, maxLength: 1048576

  * `:name` - **required** - `String.t()`
    The plugin name declared in `.codex-plugin/plugin.json`.
    Constraints: minLength: 1, maxLength: 64

  * `:source` - **required** - `ExOpenAI.Components.InlineCapabilitySourceParam.t()`
    The inline ZIP archive.

  * `:type` - **required** - `:inline`
    The type of the object. Always `inline`.
    Allowed values: `"inline"`
    Default: `"inline"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          description: String.t(),
          name: String.t(),
          source: ExOpenAI.Components.InlineCapabilitySourceParam.t(),
          type: :inline
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:description) => String.t(),
              required(:name) => String.t(),
              required(:source) => ExOpenAI.Components.InlineCapabilitySourceParam.input(),
              required(:type) => :inline | String.t()
            }
  defstruct [:description, :name, :source, :type]
end
