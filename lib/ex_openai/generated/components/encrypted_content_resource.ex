defmodule ExOpenAI.Components.EncryptedContentResource do
  use ExOpenAI.Jason

  @moduledoc """
  Encrypted content exchanged between agents.

  ## Fields

  * `:encrypted_content` - **required** - `String.t()`
    The encrypted content payload.
    Constraints: minLength: 0

  * `:type` - **required** - `:encrypted_content`
    The content type. Always `encrypted_content`.
    Allowed values: `"encrypted_content"`
    Default: `"encrypted_content"`
  """
  @type t() :: %{__struct__: __MODULE__, encrypted_content: String.t(), type: :encrypted_content}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:encrypted_content) => String.t(),
              required(:type) => :encrypted_content | String.t()
            }
  defstruct [:encrypted_content, :type]
end
