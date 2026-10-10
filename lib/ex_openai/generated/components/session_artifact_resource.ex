defmodule ExOpenAI.Components.SessionArtifactResource do
  use ExOpenAI.Jason

  @moduledoc """
  An immutable file published by a completed hosted session turn.

  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp, in seconds, when the artifact was published.
    Format: `int64`

  * `:environment_id` - **required** - `String.t()`
    The ID of the environment that produced the artifact.
    Constraints: minLength: 0

  * `:id` - **required** - `String.t()`
    The immutable artifact ID.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.session.artifact"`
    The object type. Always `agent.session.artifact`.
    Allowed values: `"agent.session.artifact"`
    Default: `"agent.session.artifact"`

  * `:path` - **required** - `String.t()`
    The original absolute file path in the execution environment.
    Constraints: minLength: 0

  * `:session_id` - **required** - `String.t()`
    The ID of the session that owns the artifact.
    Constraints: minLength: 0

  * `:size_bytes` - **required** - `integer()`
    The immutable artifact size in bytes.
    Format: `int64`
    Constraints: minimum: 0

  * `:turn_id` - **required** - `String.t()`
    The ID of the completed turn that published the artifact.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          environment_id: String.t(),
          id: String.t(),
          object: :"agent.session.artifact",
          path: String.t(),
          session_id: String.t(),
          size_bytes: integer(),
          turn_id: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:environment_id) => String.t(),
              required(:id) => String.t(),
              required(:object) => :"agent.session.artifact" | String.t(),
              required(:path) => String.t(),
              required(:session_id) => String.t(),
              required(:size_bytes) => integer(),
              required(:turn_id) => String.t()
            }
  defstruct [
    :created_at,
    :environment_id,
    :id,
    :object,
    :path,
    :session_id,
    :size_bytes,
    :turn_id
  ]
end
