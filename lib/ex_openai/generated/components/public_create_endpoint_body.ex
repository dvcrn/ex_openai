defmodule ExOpenAI.Components.PublicCreateEndpointBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema PublicCreateEndpointBody.

  ## Fields

  * `:event_types` - **required** - `list(ExOpenAI.Components.ProjectEventTypeEnum.t())`
    The event types that trigger deliveries to this endpoint.
    Constraints: minItems: 1

  * `:name` - **required** - `String.t()`
    A human-readable name for the webhook endpoint.
    Constraints: minLength: 1, maxLength: 256

  * `:url` - **required** - `String.t()`
    The HTTPS URL that receives webhook deliveries.
    Constraints: maxLength: 2048, pattern: "^https://"
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_types: list(ExOpenAI.Components.ProjectEventTypeEnum.t()),
          name: String.t(),
          url: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:event_types) => list(ExOpenAI.Components.ProjectEventTypeEnum.input()),
              required(:name) => String.t(),
              required(:url) => String.t()
            }
  defstruct [:event_types, :name, :url]
end
