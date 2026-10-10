defmodule ExOpenAI.Components.GcpExternalStorageProviderResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema GcpExternalStorageProviderResponse.

  ## Fields

  * `:audience` - **required** - `String.t()`

  * `:bucket` - **required** - `String.t()`

  * `:region` - **required** - `String.t()`

  * `:type` - **required** - `:gcp`
    Allowed values: `"gcp"`
    Default: `"gcp"`

  * `:workload_identity_pool_id` - **required** - `String.t()`

  * `:workload_identity_project_number` - **required** - `String.t()`

  * `:workload_identity_provider_id` - **required** - `String.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          audience: String.t(),
          bucket: String.t(),
          region: String.t(),
          type: :gcp,
          workload_identity_pool_id: String.t(),
          workload_identity_project_number: String.t(),
          workload_identity_provider_id: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:audience) => String.t(),
              required(:bucket) => String.t(),
              required(:region) => String.t(),
              required(:type) => :gcp | String.t(),
              required(:workload_identity_pool_id) => String.t(),
              required(:workload_identity_project_number) => String.t(),
              required(:workload_identity_provider_id) => String.t()
            }
  defstruct [
    :audience,
    :bucket,
    :region,
    :type,
    :workload_identity_pool_id,
    :workload_identity_project_number,
    :workload_identity_provider_id
  ]
end
