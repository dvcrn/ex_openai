defmodule ExOpenAI.Components.ProjectServiceAccountApiKey do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ProjectServiceAccountApiKey.

  ## Fields

  * `:created_at` - **required** - `integer()`
    Format: `unixtime`

  * `:expires_at` - **optional** - `integer() | nil`
    The Unix timestamp (in seconds) when the API key expires, or null if it does not expire.

  * `:id` - **required** - `String.t()`

  * `:name` - **required** - `String.t()`

  * `:object` - **required** - `:"organization.project.service_account.api_key"`
    The object type, which is always `organization.project.service_account.api_key`
    Allowed values: `"organization.project.service_account.api_key"`

  * `:value` - **required** - `String.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          expires_at: (integer() | nil) | nil,
          id: String.t(),
          name: String.t(),
          object: :"organization.project.service_account.api_key",
          value: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              optional(:expires_at) => integer() | nil,
              required(:id) => String.t(),
              required(:name) => String.t(),
              required(:object) => :"organization.project.service_account.api_key" | String.t(),
              required(:value) => String.t()
            }
  defstruct [:created_at, :expires_at, :id, :name, :object, :value]
end
