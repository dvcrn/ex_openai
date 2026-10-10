defmodule ExOpenAI.Components.SessionTurnTraceResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema SessionTurnTraceResource.

  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp in seconds when the root turn was created.
    Format: `int64`

  * `:id` - **required** - `String.t()`
    The root turn ID. Use this ID as the pagination anchor.
    Constraints: minLength: 0

  * `:object` - **required** - `:"agent.session.trace"`
    The object type, which is always `agent.session.trace`.
    Allowed values: `"agent.session.trace"`
    Default: `"agent.session.trace"`

  * `:otlp` - **required** - `map()`
    An OTLP JSON ExportTraceServiceRequest containing resourceSpans. Only currently published data is returned; later trace updates are not awaited.

  * `:session_id` - **required** - `String.t()`
    The session that owns this trace.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          id: String.t(),
          object: :"agent.session.trace",
          otlp: map(),
          session_id: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:id) => String.t(),
              required(:object) => :"agent.session.trace" | String.t(),
              required(:otlp) => map(),
              required(:session_id) => String.t()
            }
  defstruct [:created_at, :id, :object, :otlp, :session_id]
end
