defmodule ExOpenAI.Components.LiveHostedShellToolInputParam do
  use ExOpenAI.Jason

  @moduledoc """
  A Responses shell tool. Use a hosted container or return local shell results with response.item.create. Domain secrets are not supported.

  ## Fields

  * `:environment` - **optional** - `ExOpenAI.Components.LiveHostedShellContainerAutoParam.t() | ExOpenAI.Components.LiveContainerReferenceParam.t() | ExOpenAI.Components.LiveLocalEnvironmentParam.t() | nil`

  * `:type` - **required** - `:shell`
    Allowed values: `"shell"`
    Default: `"shell"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          environment:
            (((ExOpenAI.Components.LiveHostedShellContainerAutoParam.t()
               | ExOpenAI.Components.LiveContainerReferenceParam.t())
              | ExOpenAI.Components.LiveLocalEnvironmentParam.t())
             | nil)
            | nil,
          type: :shell
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:environment) =>
                ((ExOpenAI.Components.LiveHostedShellContainerAutoParam.input()
                  | ExOpenAI.Components.LiveContainerReferenceParam.input())
                 | ExOpenAI.Components.LiveLocalEnvironmentParam.input())
                | nil,
              required(:type) => :shell | String.t()
            }
  defstruct [:environment, :type]
end
