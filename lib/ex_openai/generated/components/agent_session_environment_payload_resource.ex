defmodule ExOpenAI.Components.AgentSessionEnvironmentPayloadResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AgentSessionEnvironmentPayloadResource.

  ## Fields

  * `:environment_id` - **optional** - `String.t()`
    The ID of the environment, when one exists.
    Constraints: minLength: 0

  * `:environment_type` - **required** - `String.t()`
    The environment type: `none`, `openai_hosted`, or `self_hosted`.
    Constraints: minLength: 0

  * `:id` - **required** - `String.t()`
    The ID of the session.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment_id: String.t() | nil,
          environment_type: String.t(),
          id: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:environment_id) => String.t(),
              required(:environment_type) => String.t(),
              required(:id) => String.t()
            }
  defstruct [:environment_id, :environment_type, :id]
end
