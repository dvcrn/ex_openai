defmodule ExOpenAI.Components.DeletedSessionResource do
  use ExOpenAI.Jason

  @moduledoc """
  A Managed Agents session removed from the public API. Physical cleanup may continue asynchronously.

  ## Fields

  * `:deleted` - **required** - `boolean()`
    Whether the session has been removed from the public API. Always `true`. Physical cleanup may still be in progress.

  * `:id` - **required** - `String.t()`
    The ID of the deleted session.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.session.deleted"`
    The object type. Always `agent.session.deleted`.
    Allowed values: `"agent.session.deleted"`
    Default: `"agent.session.deleted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          deleted: boolean(),
          id: String.t(),
          object: :"agent.session.deleted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:deleted) => boolean(),
              required(:id) => String.t(),
              required(:object) => :"agent.session.deleted" | String.t()
            }
  defstruct [:deleted, :id, :object]
end
