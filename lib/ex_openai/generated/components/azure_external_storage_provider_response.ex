defmodule ExOpenAI.Components.AzureExternalStorageProviderResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AzureExternalStorageProviderResponse.

  ## Fields

  * `:account_name` - **required** - `String.t()`

  * `:container` - **required** - `String.t()`

  * `:region` - **required** - `String.t()`

  * `:resource_group` - **required** - `String.t()`

  * `:subscription_id` - **required** - `String.t()`

  * `:tenant_id` - **required** - `String.t()`

  * `:type` - **required** - `:azure`
    Allowed values: `"azure"`
    Default: `"azure"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          account_name: String.t(),
          container: String.t(),
          region: String.t(),
          resource_group: String.t(),
          subscription_id: String.t(),
          tenant_id: String.t(),
          type: :azure
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:account_name) => String.t(),
              required(:container) => String.t(),
              required(:region) => String.t(),
              required(:resource_group) => String.t(),
              required(:subscription_id) => String.t(),
              required(:tenant_id) => String.t(),
              required(:type) => :azure | String.t()
            }
  defstruct [
    :account_name,
    :container,
    :region,
    :resource_group,
    :subscription_id,
    :tenant_id,
    :type
  ]
end
