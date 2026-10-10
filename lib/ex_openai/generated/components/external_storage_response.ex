defmodule ExOpenAI.Components.ExternalStorageResponse do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ExternalStorageResponse.

  ## Fields

  * `:created_at` - **required** - `integer()`
    Format: `unixtime`

  * `:geography` - **required** - `String.t()`

  * `:id` - **required** - `String.t()`

  * `:object` - **required** - `:"organization.external_storage"`
    Allowed values: `"organization.external_storage"`
    Default: `"organization.external_storage"`

  * `:project_id` - **required** - `String.t()`

  * `:provider` - **required** - `ExOpenAI.Components.AwsExternalStorageProviderResponse.t() | ExOpenAI.Components.AzureExternalStorageProviderResponse.t() | ExOpenAI.Components.GcpExternalStorageProviderResponse.t() | ExOpenAI.Components.OciExternalStorageProviderResponse.t()`

  * `:status` - **required** - `ExOpenAI.Components.ExternalStorageStatus.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          geography: String.t(),
          id: String.t(),
          object: :"organization.external_storage",
          project_id: String.t(),
          provider:
            ((ExOpenAI.Components.AwsExternalStorageProviderResponse.t()
              | ExOpenAI.Components.AzureExternalStorageProviderResponse.t())
             | ExOpenAI.Components.GcpExternalStorageProviderResponse.t())
            | ExOpenAI.Components.OciExternalStorageProviderResponse.t(),
          status: ExOpenAI.Components.ExternalStorageStatus.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:geography) => String.t(),
              required(:id) => String.t(),
              required(:object) => :"organization.external_storage" | String.t(),
              required(:project_id) => String.t(),
              required(:provider) =>
                ((ExOpenAI.Components.AwsExternalStorageProviderResponse.input()
                  | ExOpenAI.Components.AzureExternalStorageProviderResponse.input())
                 | ExOpenAI.Components.GcpExternalStorageProviderResponse.input())
                | ExOpenAI.Components.OciExternalStorageProviderResponse.input(),
              required(:status) => ExOpenAI.Components.ExternalStorageStatus.input()
            }
  defstruct [:created_at, :geography, :id, :object, :project_id, :provider, :status]
end
