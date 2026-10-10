defmodule ExOpenAI.Components.SafetyAlertResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema SafetyAlertResource.

  ## Fields

  * `:created_at` - **required** - `integer()`
    Format: `unixtime`

  * `:detailed_explanation` - **optional** - `String.t() | nil`

  * `:error_type` - **required** - `ExOpenAI.Components.SafetyAlertErrorType.t()`

  * `:id` - **required** - `String.t()`

  * `:model` - **required** - `String.t()`

  * `:object` - **required** - `:"safety.alert"`
    Allowed values: `"safety.alert"`
    Default: `"safety.alert"`

  * `:reason` - **required** - `String.t() | nil`

  * `:request_id` - **required** - `String.t()`

  * `:request_paused` - **required** - `boolean()`
    Whether block registration succeeded for this request. This does not confirm that response execution stopped.

  * `:response_id` - **required** - `String.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          detailed_explanation: (String.t() | nil) | nil,
          error_type: ExOpenAI.Components.SafetyAlertErrorType.t(),
          id: String.t(),
          model: String.t(),
          object: :"safety.alert",
          reason: String.t() | nil,
          request_id: String.t(),
          request_paused: boolean(),
          response_id: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              optional(:detailed_explanation) => String.t() | nil,
              required(:error_type) => ExOpenAI.Components.SafetyAlertErrorType.input(),
              required(:id) => String.t(),
              required(:model) => String.t(),
              required(:object) => :"safety.alert" | String.t(),
              required(:reason) => String.t() | nil,
              required(:request_id) => String.t(),
              required(:request_paused) => boolean(),
              required(:response_id) => String.t()
            }
  defstruct [
    :created_at,
    :detailed_explanation,
    :error_type,
    :id,
    :model,
    :object,
    :reason,
    :request_id,
    :request_paused,
    :response_id
  ]
end
