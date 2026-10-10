defmodule ExOpenAI.Components.WebSearchLocationResource do
  use ExOpenAI.Jason

  @moduledoc """
  Approximate user location used to localize web search results.

  ## Fields

  * `:city` - **required** - `String.t() | nil`
    The city name.
    Constraints: minLength: 0

  * `:country` - **required** - `String.t() | nil`
    The two-letter ISO country code, such as `US`.
    Constraints: minLength: 0

  * `:region` - **required** - `String.t() | nil`
    The region or state name.
    Constraints: minLength: 0

  * `:timezone` - **required** - `String.t() | nil`
    The IANA timezone, such as `America/Los_Angeles`.
    Constraints: minLength: 0
  """
  @type t() :: %{
          __struct__: __MODULE__,
          city: String.t() | nil,
          country: String.t() | nil,
          region: String.t() | nil,
          timezone: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:city) => String.t() | nil,
              required(:country) => String.t() | nil,
              required(:region) => String.t() | nil,
              required(:timezone) => String.t() | nil
            }
  defstruct [:city, :country, :region, :timezone]
end
