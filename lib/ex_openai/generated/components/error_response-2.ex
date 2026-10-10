defmodule :"Elixir.ExOpenAI.Components.ErrorResponse-2" do
  use ExOpenAI.Jason

  @moduledoc """
  An API error response.

  ## Fields

  * `:error` - **required** - `ExOpenAI.Components.ErrorBodyResource.t()`
    The error returned by the API.
  """
  @type t() :: %{__struct__: __MODULE__, error: ExOpenAI.Components.ErrorBodyResource.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:error) => ExOpenAI.Components.ErrorBodyResource.input()}
  defstruct [:error]
end
