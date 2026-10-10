defmodule ExOpenAI.Components.OciExternalStorageProviderResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema OciExternalStorageProviderResponse.

  ## Fields

  * `:bucket` - **required** - `String.t()`

  * `:region` - **required** - `String.t()`

  * `:tenancy_ocid` - **required** - `String.t()`

  * `:type` - **required** - `:oci`
    Allowed values: `"oci"`
    Default: `"oci"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          bucket: String.t(),
          region: String.t(),
          tenancy_ocid: String.t(),
          type: :oci
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:bucket) => String.t(),
              required(:region) => String.t(),
              required(:tenancy_ocid) => String.t(),
              required(:type) => :oci | String.t()
            }
  defstruct [:bucket, :region, :tenancy_ocid, :type]
end
