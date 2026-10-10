defmodule ExOpenAI.Components.WebSearchActionResource do
  @moduledoc """
  An action performed by the web search tool.

  ## Type

  `ExOpenAI.Components.WebSearchActionResourceSearch.t() | ExOpenAI.Components.WebSearchActionResourceOpenPage.t() | ExOpenAI.Components.WebSearchActionResourceFindInPage.t() | ExOpenAI.Components.WebSearchActionResourceOther.t()`
  """
  @type t() ::
          ((ExOpenAI.Components.WebSearchActionResourceSearch.t()
            | ExOpenAI.Components.WebSearchActionResourceOpenPage.t())
           | ExOpenAI.Components.WebSearchActionResourceFindInPage.t())
          | ExOpenAI.Components.WebSearchActionResourceOther.t()
  @type input() ::
          ((ExOpenAI.Components.WebSearchActionResourceSearch.input()
            | ExOpenAI.Components.WebSearchActionResourceOpenPage.input())
           | ExOpenAI.Components.WebSearchActionResourceFindInPage.input())
          | ExOpenAI.Components.WebSearchActionResourceOther.input()
end
