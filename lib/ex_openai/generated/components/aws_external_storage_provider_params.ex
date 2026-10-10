defmodule ExOpenAI.Components.AwsExternalStorageProviderParams do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AwsExternalStorageProviderParams.

  ## Fields

  * `:bucket` - **required** - `String.t()`

  * `:role_arn` - **required** - `String.t()`

  * `:type` - **required** - `:aws`
    Allowed values: `"aws"`
    Default: `"aws"`
  """
  @type t() :: %{__struct__: __MODULE__, bucket: String.t(), role_arn: String.t(), type: :aws}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:bucket) => String.t(),
              required(:role_arn) => String.t(),
              required(:type) => :aws | String.t()
            }
  defstruct [:bucket, :role_arn, :type]
end
