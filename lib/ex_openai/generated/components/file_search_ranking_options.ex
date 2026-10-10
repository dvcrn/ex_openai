defmodule ExOpenAI.Components.FileSearchRankingOptions do
  use ExOpenAI.Jason

  @moduledoc """
  The ranking options for the file search. If not specified, the file search tool will use the `auto` ranker and a score_threshold of 0.

  See the [file search tool documentation](https://developers.openai.com/api/docs/guides/tools-file-search#retrieval-customization) for more information.


  ## Fields

  * `:ranker` - **optional** - `ExOpenAI.Components.FileSearchRanker.t()`

  * `:score_threshold` - **required** - `number()`
    The score threshold for the file search. All values must be a floating point number between 0 and 1.
    Constraints: minimum: 0, maximum: 1
  """
  @type t() :: %{
          __struct__: __MODULE__,
          ranker: ExOpenAI.Components.FileSearchRanker.t() | nil,
          score_threshold: number()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:ranker) => ExOpenAI.Components.FileSearchRanker.input(),
              required(:score_threshold) => number()
            }
  defstruct [:ranker, :score_threshold]
end
