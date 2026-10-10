defmodule ExOpenAI.Components.DeletedWebhookEndpointResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema DeletedWebhookEndpointResource.

  ## Fields

  * `:deleted` - **required** - `boolean()`
    Whether the endpoint was deleted.

  * `:id` - **required** - `String.t()`
    The ID of the deleted webhook endpoint.

  * `:object` - **required** - `:"webhook_endpoint.deleted"`
    The object type, which is always webhook_endpoint.deleted.
    Allowed values: `"webhook_endpoint.deleted"`
    Default: `"webhook_endpoint.deleted"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          deleted: boolean(),
          id: String.t(),
          object: :"webhook_endpoint.deleted"
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:deleted) => boolean(),
              required(:id) => String.t(),
              required(:object) => :"webhook_endpoint.deleted" | String.t()
            }
  defstruct [:deleted, :id, :object]
end
