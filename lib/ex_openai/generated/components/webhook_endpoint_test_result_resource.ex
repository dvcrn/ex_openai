defmodule ExOpenAI.Components.WebhookEndpointTestResultResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema WebhookEndpointTestResultResource.

  ## Fields

  * `:event_type` - **required** - `String.t()`
    The event type sent in the test.

  * `:object` - **required** - `:"webhook_endpoint.test"`
    The object type, which is always webhook_endpoint.test.
    Allowed values: `"webhook_endpoint.test"`
    Default: `"webhook_endpoint.test"`

  * `:status_code` - **required** - `integer()`
    The HTTP status code returned by the endpoint.

  * `:success` - **required** - `boolean()`
    Whether the test request completed. Always true for returned results; use status_code to determine the endpoint response.
    Allowed values: `true`
    Default: `true`

  * `:webhook_endpoint_id` - **required** - `String.t()`
    The ID of the webhook endpoint that received the test.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_type: String.t(),
          object: :"webhook_endpoint.test",
          status_code: integer(),
          success: boolean(),
          webhook_endpoint_id: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_type) => String.t(),
              required(:object) => :"webhook_endpoint.test" | String.t(),
              required(:status_code) => integer(),
              required(:success) => boolean(),
              required(:webhook_endpoint_id) => String.t()
            }
  defstruct [:event_type, :object, :status_code, :success, :webhook_endpoint_id]
end
