defmodule ExOpenAI.Components.LiveSessionUsage do
  use ExOpenAI.Jason

  @moduledoc """
  Cumulative audio duration for a Live session. Values are totals for the session, not increments to sum across usage events.

  ## Fields

  * `:seconds` - **required** - `number()`
    The cumulative Live audio duration in seconds. Do not sum this value across usage events.
  """
  @type t() :: %{__struct__: __MODULE__, seconds: number()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:seconds) => number()}
  defstruct [:seconds]
end
