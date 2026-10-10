defmodule ExOpenAI.Components.LiveCustomVoiceParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveCustomVoiceParam.

  ## Fields

  * `:id` - **required** - `String.t()`
    Constraints: minLength: 1, maxLength: 128
  """
  @type t() :: %{__struct__: __MODULE__, id: String.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:id) => String.t()}
  defstruct [:id]
end
