defmodule ExOpenAI.Components.SafetyCaseNotice do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema SafetyCaseNotice.

  ## Fields

  * `:type` - **required** - `ExOpenAI.Components.SafetyCaseNoticeType.t()`
  """
  @type t() :: %{__struct__: __MODULE__, type: ExOpenAI.Components.SafetyCaseNoticeType.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => ExOpenAI.Components.SafetyCaseNoticeType.input()}
  defstruct [:type]
end
