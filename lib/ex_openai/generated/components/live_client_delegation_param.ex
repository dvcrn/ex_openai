defmodule ExOpenAI.Components.LiveClientDelegationParam do
  use ExOpenAI.Jason

  @moduledoc """
  Delegate tasks to your application. The Live session emits delegation events that your backend handles.

  ## Fields

  * `:type` - **required** - `:client`
    The delegation owner. Always `client` for tasks handled by your application.
    Allowed values: `"client"`
    Default: `"client"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :client}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :client | String.t()}
  defstruct [:type]
end
