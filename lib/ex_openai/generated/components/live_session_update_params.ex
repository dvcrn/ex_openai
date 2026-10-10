defmodule ExOpenAI.Components.LiveSessionUpdateParams do
  use ExOpenAI.Jason

  @moduledoc """
  Changes to an active Live session. Only delegation backend settings can be updated after startup.

  ## Fields

  * `:delegation` - **optional** - `ExOpenAI.Components.LiveClientDelegationParam.t() | ExOpenAI.Components.LiveResponsesDelegationUpdateParam.t() | nil`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          delegation:
            ((ExOpenAI.Components.LiveClientDelegationParam.t()
              | ExOpenAI.Components.LiveResponsesDelegationUpdateParam.t())
             | nil)
            | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:delegation) =>
                (ExOpenAI.Components.LiveClientDelegationParam.input()
                 | ExOpenAI.Components.LiveResponsesDelegationUpdateParam.input())
                | nil
            }
  defstruct [:delegation]
end
