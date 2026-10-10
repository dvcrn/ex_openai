defmodule ExOpenAI.Components.WebhookEndpointWithSecretResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema WebhookEndpointWithSecretResource.

  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp when the endpoint was created.
    Format: `unixtime`

  * `:event_types` - **required** - `list(String.t())`
    The event types that trigger deliveries to this endpoint.

  * `:id` - **required** - `String.t()`
    The unique ID of the webhook endpoint.

  * `:name` - **required** - `String.t()`
    The human-readable name of the endpoint.

  * `:object` - **required** - `:webhook_endpoint`
    The object type, which is always webhook_endpoint.
    Allowed values: `"webhook_endpoint"`
    Default: `"webhook_endpoint"`

  * `:signing_secret` - **required** - `String.t()`
    The endpoint's signing secret. This is returned only when the endpoint is created or the secret is rotated.

  * `:signing_secret_hint` - **required** - `String.t() | nil`

  * `:updated_at` - **optional** - `integer()`
    The Unix timestamp of the last endpoint configuration or signing-secret change. Initialized at creation; tests and unchanged updates do not advance it.
    Format: `unixtime`

  * `:url` - **required** - `String.t()`
    The HTTPS URL that receives webhook deliveries.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          event_types: list(String.t()),
          id: String.t(),
          name: String.t(),
          object: :webhook_endpoint,
          signing_secret: String.t(),
          signing_secret_hint: String.t() | nil,
          updated_at: integer() | nil,
          url: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:event_types) => list(String.t()),
              required(:id) => String.t(),
              required(:name) => String.t(),
              required(:object) => :webhook_endpoint | String.t(),
              required(:signing_secret) => String.t(),
              required(:signing_secret_hint) => String.t() | nil,
              optional(:updated_at) => integer(),
              required(:url) => String.t()
            }
  defstruct [
    :created_at,
    :event_types,
    :id,
    :name,
    :object,
    :signing_secret,
    :signing_secret_hint,
    :updated_at,
    :url
  ]
end
