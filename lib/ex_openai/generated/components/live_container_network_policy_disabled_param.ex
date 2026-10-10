defmodule ExOpenAI.Components.LiveContainerNetworkPolicyDisabledParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveContainerNetworkPolicyDisabledParam.

  ## Fields

  * `:type` - **required** - `:disabled`
    Disable outbound network access. Always `disabled`.
    Allowed values: `"disabled"`
    Default: `"disabled"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :disabled}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :disabled | String.t()}
  defstruct [:type]
end
