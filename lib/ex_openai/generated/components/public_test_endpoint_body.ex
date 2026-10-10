defmodule ExOpenAI.Components.PublicTestEndpointBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema PublicTestEndpointBody.

  ## Fields

  * `:event_type` - **required** - `ExOpenAI.Components.ProjectEventTypeEnum.t()`
    The event type to send as a sample delivery.
  """
  @type t() :: %{__struct__: __MODULE__, event_type: ExOpenAI.Components.ProjectEventTypeEnum.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:event_type) => ExOpenAI.Components.ProjectEventTypeEnum.input()}
  defstruct [:event_type]
end
