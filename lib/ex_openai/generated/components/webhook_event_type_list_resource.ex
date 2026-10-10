defmodule ExOpenAI.Components.WebhookEventTypeListResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema WebhookEventTypeListResource.

  ## Fields

  * `:data` - **required** - `list(String.t())`
    The webhook event types available to the authenticated project.

  * `:object` - **required** - `:list`
    The object type, which is always list.
    Allowed values: `"list"`
    Default: `"list"`
  """
  @type t() :: %{__struct__: __MODULE__, data: list(String.t()), object: :list}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:data) => list(String.t()), required(:object) => :list | String.t()}
  defstruct [:data, :object]
end
