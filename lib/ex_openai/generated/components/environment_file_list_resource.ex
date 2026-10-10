defmodule ExOpenAI.Components.EnvironmentFileListResource do
  use ExOpenAI.Jason

  @moduledoc """
  A paginated list of live execution environment files.

  ## Fields

  * `:data` - **required** - `list(ExOpenAI.Components.EnvironmentFileResource.t())`
    Files available on the current page.
    Constraints: minItems: 0, maxItems: 2000

  * `:has_more` - **required** - `boolean()`
    Whether more files follow this page.

  * `:next` - **required** - `String.t() | nil`
    The opaque cursor to use when requesting the next page, if any.
    Constraints: minLength: 0

  * `:object` - **required** - `ExOpenAI.Components.EnvironmentFilePageObjectResource.t()`
    The object type. Always `page`.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          data: list(ExOpenAI.Components.EnvironmentFileResource.t()),
          has_more: boolean(),
          next: String.t() | nil,
          object: ExOpenAI.Components.EnvironmentFilePageObjectResource.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:data) => list(ExOpenAI.Components.EnvironmentFileResource.input()),
              required(:has_more) => boolean(),
              required(:next) => String.t() | nil,
              required(:object) => ExOpenAI.Components.EnvironmentFilePageObjectResource.input()
            }
  defstruct [:data, :has_more, :next, :object]
end
