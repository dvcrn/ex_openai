defmodule ExOpenAI.Components.AgentSessionConnectPayloadResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AgentSessionConnectPayloadResource.

  ## Fields

  * `:remote_url` - **required** - `String.t()`
    The URL used to connect the self-hosted environment.
    Constraints: minLength: 0
  """
  @type t() :: %{__struct__: __MODULE__, remote_url: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:remote_url) => String.t()}
  defstruct [:remote_url]
end
