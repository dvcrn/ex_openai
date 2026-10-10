defmodule ExOpenAI.Components.WebSearchLocationParam do
  use ExOpenAI.Jason

  @moduledoc """
  Approximate user location used to localize web search results.

  ## Fields

  * `:city` - **optional** - `String.t() | nil`
    The city name.
    Constraints: minLength: 0, maxLength: 1048576

  * `:country` - **optional** - `String.t() | nil`
    The two-letter ISO country code, such as `US`.
    Constraints: minLength: 0, maxLength: 1048576

  * `:region` - **optional** - `String.t() | nil`
    The region or state name.
    Constraints: minLength: 0, maxLength: 1048576

  * `:timezone` - **optional** - `String.t() | nil`
    The IANA timezone, such as `America/Los_Angeles`.
    Constraints: minLength: 0, maxLength: 1048576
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
              optional(:city) => String.t() | nil,
              optional(:country) => String.t() | nil,
              optional(:region) => String.t() | nil,
              optional(:timezone) => String.t() | nil
            }
  defstruct [:city, :country, :region, :timezone]
end
