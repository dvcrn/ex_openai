defmodule ExOpenAI.Components.DeletedSessionArtifactResource do
  use ExOpenAI.Jason

  @moduledoc """
  Confirmation that an immutable session artifact was deleted.

  ## Fields

  * `:deleted` - **required** - `boolean()`
    Whether the session artifact was deleted. Always `true`.

  * `:id` - **required** - `String.t()`
    The ID of the deleted session artifact.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.session.artifact.deleted"`
    The object type. Always `agent.session.artifact.deleted`.
    Allowed values: `"agent.session.artifact.deleted"`
    Default: `"agent.session.artifact.deleted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          deleted: boolean(),
          id: String.t(),
          object: :"agent.session.artifact.deleted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:deleted) => boolean(),
              required(:id) => String.t(),
              required(:object) => :"agent.session.artifact.deleted" | String.t()
            }
  defstruct [:deleted, :id, :object]
end
