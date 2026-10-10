defmodule ExOpenAI.Components.LiveNamespaceToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveNamespaceToolInputParam.

  ## Fields

  * `:type` - **required** - `:namespace`
    Allowed values: `"namespace"`
    Default: `"namespace"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :namespace}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :namespace | String.t()}
  defstruct [:type]
end
