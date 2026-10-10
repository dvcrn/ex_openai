defmodule ExOpenAI.Components.McpOauthTokenEndpointAuthResourceClientSecretPost do
  use ExOpenAI.Jason

  @moduledoc """
  Sends the client ID and secret in the token request body.

  ## Fields

  * `:type` - **required** - `:client_secret_post`
    The type of the object. Always `client_secret_post`.
    Allowed values: `"client_secret_post"`
    Default: `"client_secret_post"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :client_secret_post}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :client_secret_post | String.t()}
  defstruct [:type]
end
