defmodule ExOpenAI.Components.SafetyCaseResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema SafetyCaseResource.

  ## Fields

  * `:created_at` - **required** - `integer()`
    Format: `unixtime`

  * `:entity_identifier` - **required** - `String.t()`

  * `:id` - **required** - `String.t()`

  * `:notice` - **required** - `ExOpenAI.Components.SafetyCaseNotice.t()`

  * `:object` - **required** - `:"safety.case"`
    Allowed values: `"safety.case"`
    Default: `"safety.case"`

  * `:reason` - **required** - `String.t() | nil`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          entity_identifier: String.t(),
          id: String.t(),
          notice: ExOpenAI.Components.SafetyCaseNotice.t(),
          object: :"safety.case",
          reason: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:entity_identifier) => String.t(),
              required(:id) => String.t(),
              required(:notice) => ExOpenAI.Components.SafetyCaseNotice.input(),
              required(:object) => :"safety.case" | String.t(),
              required(:reason) => String.t() | nil
            }
  defstruct [:created_at, :entity_identifier, :id, :notice, :object, :reason]
end
