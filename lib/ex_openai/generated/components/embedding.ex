defmodule ExOpenAI.Components.Embedding do
  use ExOpenAI.Jason

  @moduledoc """
  Represents an embedding vector returned by embedding endpoint.


  ## Fields

  * `:embedding` - **required** - `list(number()) | String.t()`
    The embedding vector, returned as a list of floats when `encoding_format` is `float` (the default), or as a base64-encoded string when `encoding_format` is `base64`. The length of the vector depends on the model as listed in the [embedding guide](https://developers.openai.com/api/docs/guides/embeddings).

  * `:index` - **required** - `integer()`
    The index of the embedding in the list of embeddings.

  * `:object` - **required** - `:embedding`
    The object type, which is always "embedding".
    Allowed values: `"embedding"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          embedding: list(number()) | String.t(),
          index: integer(),
          object: :embedding
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:embedding) => list(number()) | String.t(),
              required(:index) => integer(),
              required(:object) => :embedding | String.t()
            }
  defstruct [:embedding, :index, :object]
end
