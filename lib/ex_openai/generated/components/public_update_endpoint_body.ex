defmodule ExOpenAI.Components.PublicUpdateEndpointBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema PublicUpdateEndpointBody.

  ## Fields

  * `:event_types` - **optional** - `list(ExOpenAI.Components.ProjectEventTypeEnum.t())`
    The complete set of event types that should trigger deliveries.
    Constraints: minItems: 1

  * `:name` - **optional** - `String.t()`
    A new human-readable name for the webhook endpoint.
    Constraints: minLength: 1, maxLength: 256

  * `:url` - **optional** - `String.t()`
    A new HTTPS URL that receives webhook deliveries.
    Constraints: maxLength: 2048, pattern: "^https://"
  """
  @type t() :: %{
          __struct__: __MODULE__,
          event_types: list(ExOpenAI.Components.ProjectEventTypeEnum.t()) | nil,
          name: String.t() | nil,
          url: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:event_types) => list(ExOpenAI.Components.ProjectEventTypeEnum.input()),
              optional(:name) => String.t(),
              optional(:url) => String.t()
            }
  defstruct [:event_types, :name, :url]
end
