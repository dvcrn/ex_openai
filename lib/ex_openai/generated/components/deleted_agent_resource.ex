defmodule ExOpenAI.Components.DeletedAgentResource do
  use ExOpenAI.Jason

  @moduledoc """
  A deleted reusable agent.

  ## Fields

  * `:deleted` - **required** - `boolean()`
    Whether the agent was deleted. Always `true`.

  * `:id` - **required** - `String.t()`
    The ID of the deleted agent.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.deleted"`
    The object type. Always `agent.deleted`.
    Allowed values: `"agent.deleted"`
    Default: `"agent.deleted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          deleted: boolean(),
          id: String.t(),
          object: :"agent.deleted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:deleted) => boolean(),
              required(:id) => String.t(),
              required(:object) => :"agent.deleted" | String.t()
            }
  defstruct [:deleted, :id, :object]
end
