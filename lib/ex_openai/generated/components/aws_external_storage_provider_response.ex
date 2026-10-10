defmodule ExOpenAI.Components.AwsExternalStorageProviderResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AwsExternalStorageProviderResponse.

  ## Fields

  * `:account_id` - **required** - `String.t()`

  * `:bucket` - **required** - `String.t()`

  * `:external_id` - **required** - `String.t()`

  * `:region` - **required** - `String.t()`

  * `:role_arn` - **required** - `String.t()`

  * `:type` - **required** - `:aws`
    Allowed values: `"aws"`
    Default: `"aws"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          account_id: String.t(),
          bucket: String.t(),
          external_id: String.t(),
          region: String.t(),
          role_arn: String.t(),
          type: :aws
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:account_id) => String.t(),
              required(:bucket) => String.t(),
              required(:external_id) => String.t(),
              required(:region) => String.t(),
              required(:role_arn) => String.t(),
              required(:type) => :aws | String.t()
            }
  defstruct [:account_id, :bucket, :external_id, :region, :role_arn, :type]
end
