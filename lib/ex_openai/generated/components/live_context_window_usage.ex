defmodule ExOpenAI.Components.LiveContextWindowUsage do
  use ExOpenAI.Jason

  @moduledoc """
  The latest measured context-window usage of the Live model. This is separate from billing usage and delegated Responses token usage.

  ## Fields

  * `:usage_ratio` - **required** - `number()`
    The latest active context token count divided by the Live model context limit. Can decrease after compaction and may lag between measured audio frames.
  """
  @type t() :: %{__struct__: __MODULE__, usage_ratio: number()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:usage_ratio) => number()}
  defstruct [:usage_ratio]
end
