defmodule ExOpenAI.Components.ExternalStorageListResource do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ExternalStorageListResource.

  ## Fields

  * `:data` - **required** - `list(ExOpenAI.Components.ExternalStorageResponse.t())`

  * `:first_id` - **required** - `String.t() | nil`

  * `:has_more` - **required** - `boolean()`

  * `:last_id` - **required** - `String.t() | nil`

  * `:object` - **required** - `:list`
    Allowed values: `"list"`
    Default: `"list"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          data: list(ExOpenAI.Components.ExternalStorageResponse.t()),
          first_id: String.t() | nil,
          has_more: boolean(),
          last_id: String.t() | nil,
          object: :list
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:data) => list(ExOpenAI.Components.ExternalStorageResponse.input()),
              required(:first_id) => String.t() | nil,
              required(:has_more) => boolean(),
              required(:last_id) => String.t() | nil,
              required(:object) => :list | String.t()
            }
  defstruct [:data, :first_id, :has_more, :last_id, :object]
end
