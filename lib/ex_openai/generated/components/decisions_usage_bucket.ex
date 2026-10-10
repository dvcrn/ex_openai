defmodule ExOpenAI.Components.DecisionsUsageBucket do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema DecisionsUsageBucket.

  ## Fields

  * `:end_time` - **required** - `integer()`

  * `:object` - **required** - `:bucket`
    Allowed values: `"bucket"`
    Default: `"bucket"`

  * `:results` - **required** - `list(ExOpenAI.Components.DecisionsUsageResult.t())`

  * `:start_time` - **required** - `integer()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          end_time: integer(),
          object: :bucket,
          results: list(ExOpenAI.Components.DecisionsUsageResult.t()),
          start_time: integer()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:end_time) => integer(),
              required(:object) => :bucket | String.t(),
              required(:results) => list(ExOpenAI.Components.DecisionsUsageResult.input()),
              required(:start_time) => integer()
            }
  defstruct [:end_time, :object, :results, :start_time]
end
