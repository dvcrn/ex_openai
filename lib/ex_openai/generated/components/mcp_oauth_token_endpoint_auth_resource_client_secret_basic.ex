defmodule ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretBasic do
  use ExOpenAI.Jason

  @moduledoc """
  Sends the client ID and secret using HTTP Basic authentication.

  ## Fields

  * `:type` - **required** - `:client_secret_basic`
    The type of the object. Always `client_secret_basic`.
    Allowed values: `"client_secret_basic"`
    Default: `"client_secret_basic"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :client_secret_basic}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :client_secret_basic | String.t()}
  defstruct [:type]
end
