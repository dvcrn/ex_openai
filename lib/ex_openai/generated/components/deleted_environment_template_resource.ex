defmodule ExOpenAI.Components.DeletedEnvironmentTemplateResource do
  use ExOpenAI.Jason

  @moduledoc """
  A deleted reusable environment template.

  ## Fields

  * `:deleted` - **required** - `boolean()`
    Whether the environment template was deleted. Always `true`.

  * `:id` - **required** - `String.t()`
    The ID of the deleted environment template.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.environment.template.deleted"`
    The object type. Always `agent.environment.template.deleted`.
    Allowed values: `"agent.environment.template.deleted"`
    Default: `"agent.environment.template.deleted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          deleted: boolean(),
          id: String.t(),
          object: :"agent.environment.template.deleted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:deleted) => boolean(),
              required(:id) => String.t(),
              required(:object) => :"agent.environment.template.deleted" | String.t()
            }
  defstruct [:deleted, :id, :object]
end
