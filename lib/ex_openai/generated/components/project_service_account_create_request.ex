defmodule ExOpenAI.Components.ProjectServiceAccountCreateRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ProjectServiceAccountCreateRequest.

  ## Fields

  * `:create_service_account_only` - **optional** - `boolean() | nil`

  * `:expires_in_seconds` - **optional** - `integer() | nil`
    Number of seconds until the initial API key expires. If omitted or null, the key does not expire unless the effective organization or project policy requires an expiration. When a policy sets a maximum lifetime, this value must be provided and must not exceed that limit. A non-null value cannot be used when `create_service_account_only` is true.

  * `:name` - **required** - `String.t()`
    The name of the service account being created.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          create_service_account_only: (boolean() | nil) | nil,
          expires_in_seconds: (integer() | nil) | nil,
          name: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:create_service_account_only) => boolean() | nil,
              optional(:expires_in_seconds) => integer() | nil,
              required(:name) => String.t()
            }
  defstruct [:create_service_account_only, :expires_in_seconds, :name]
end
