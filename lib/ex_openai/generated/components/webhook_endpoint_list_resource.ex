defmodule ExOpenAI.Components.WebhookEndpointListResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema WebhookEndpointListResource.

  ## Fields

  * `:data` - **required** - `list(ExOpenAI.Components.WebhookEndpointBody.t())`
    The webhook endpoints in this page.

  * `:first_id` - **required** - `String.t() | nil`

  * `:has_more` - **required** - `boolean()`
    Whether more webhook endpoints are available.

  * `:last_id` - **required** - `String.t() | nil`

  * `:object` - **required** - `:list`
    The object type, which is always list.
    Allowed values: `"list"`
    Default: `"list"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          data: list(ExOpenAI.Components.WebhookEndpointBody.t()),
          first_id: String.t() | nil,
          has_more: boolean(),
          last_id: String.t() | nil,
          object: :list
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:data) => list(ExOpenAI.Components.WebhookEndpointBody.input()),
              required(:first_id) => String.t() | nil,
              required(:has_more) => boolean(),
              required(:last_id) => String.t() | nil,
              required(:object) => :list | String.t()
            }
  defstruct [:data, :first_id, :has_more, :last_id, :object]
end
