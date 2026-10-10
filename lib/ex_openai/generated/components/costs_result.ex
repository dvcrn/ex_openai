defmodule ExOpenAI.Components.CostsResult do
  use ExOpenAI.Jason

  @moduledoc """
  The aggregated costs details of the specific time bucket.

  ## Fields

  * `:amount` - **optional** - `%{optional(:currency) => String.t(), optional(:value) => number()}`
    The monetary value in its associated currency.

  * `:api_key_id` - **optional** - `String.t() | nil`

  * `:api_source` - **optional** - `:agents_api | :unlabeled | nil`
    When grouped by `api_source`, `agents_api` identifies attributed Agents API activity and `unlabeled` includes all records without published source attribution, including historical and unknown origins. Unlabeled does not imply direct API usage. Without source grouping, this field is null.

  * `:line_item` - **optional** - `String.t() | nil`

  * `:object` - **required** - `:"organization.costs.result"`
    Allowed values: `"organization.costs.result"`

  * `:project_id` - **optional** - `String.t() | nil`

  * `:quantity` - **optional** - `number() | nil`

  * `:quantity_unit` - **optional** - `String.t() | :tokens | :"1000_tokens" | :duration_seconds | :duration_minutes | :duration_hours | :gibibyte_hours | :images | :characters | nil`
    The unit of the `quantity` value. If no single supported unit applies to the result, this field is `null`.

  * `:user_id` - **optional** - `String.t() | nil`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          amount: %{optional(:currency) => String.t(), optional(:value) => number()} | nil,
          api_key_id: (String.t() | nil) | nil,
          api_source: ((:agents_api | :unlabeled) | nil) | nil,
          line_item: (String.t() | nil) | nil,
          object: :"organization.costs.result",
          project_id: (String.t() | nil) | nil,
          quantity: (number() | nil) | nil,
          quantity_unit:
            ((String.t()
              | ((((((:tokens | :"1000_tokens") | :duration_seconds) | :duration_minutes)
                   | :duration_hours)
                  | :gibibyte_hours)
                 | :images)
              | :characters)
             | nil)
            | nil,
          user_id: (String.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:amount) => %{
                optional(:currency) => String.t(),
                optional(:value) => number()
              },
              optional(:api_key_id) => String.t() | nil,
              optional(:api_source) => ((:agents_api | :unlabeled) | String.t()) | nil,
              optional(:line_item) => String.t() | nil,
              required(:object) => :"organization.costs.result" | String.t(),
              optional(:project_id) => String.t() | nil,
              optional(:quantity) => number() | nil,
              optional(:quantity_unit) =>
                (String.t()
                 | (((((((:tokens | :"1000_tokens") | :duration_seconds) | :duration_minutes)
                       | :duration_hours)
                      | :gibibyte_hours)
                     | :images)
                    | :characters)
                 | String.t())
                | nil,
              optional(:user_id) => String.t() | nil
            }
  defstruct [
    :amount,
    :api_key_id,
    :api_source,
    :line_item,
    :object,
    :project_id,
    :quantity,
    :quantity_unit,
    :user_id
  ]
end
