defmodule ExOpenAI.Components.LiveApplyPatchToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveApplyPatchToolInputParam.

  ## Fields

  * `:type` - **required** - `:apply_patch`
    Allowed values: `"apply_patch"`
    Default: `"apply_patch"`
  """
  @type t() :: %{__struct__: __MODULE__, type: :apply_patch}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :apply_patch | String.t()}
  defstruct [:type]
end
