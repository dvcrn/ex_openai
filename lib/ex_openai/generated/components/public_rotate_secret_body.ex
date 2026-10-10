defmodule ExOpenAI.Components.PublicRotateSecretBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema PublicRotateSecretBody.

  ## Fields

  * `:keep_old_secret_active_for_24_hours` - **optional** - `boolean()`
    Whether to keep the previous signing secret valid for 24 hours after rotation. Defaults to false, which invalidates the previous secret immediately.
  """
  @type t() :: %{__struct__: __MODULE__, keep_old_secret_active_for_24_hours: boolean() | nil}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{optional(:keep_old_secret_active_for_24_hours) => boolean()}
  defstruct [:keep_old_secret_active_for_24_hours]
end
