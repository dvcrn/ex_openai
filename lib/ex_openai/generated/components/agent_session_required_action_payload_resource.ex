defmodule ExOpenAI.Components.AgentSessionRequiredActionPayloadResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AgentSessionRequiredActionPayloadResource.

  ## Fields

  * `:type` - **required** - `ExOpenAI.Components.AgentSessionRequiredActionTypeResource.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          type: ExOpenAI.Components.AgentSessionRequiredActionTypeResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:type) =>
                ExOpenAI.Components.AgentSessionRequiredActionTypeResource.input()
            }
  defstruct [:type]
end
