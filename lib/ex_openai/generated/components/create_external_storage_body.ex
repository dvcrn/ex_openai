defmodule ExOpenAI.Components.CreateExternalStorageBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema CreateExternalStorageBody.

  ## Fields

  * `:project_id` - **required** - `String.t()`

  * `:provider` - **required** - `ExOpenAI.Components.AwsExternalStorageProviderParams.t() | ExOpenAI.Components.AzureExternalStorageProviderParams.t() | ExOpenAI.Components.GcpExternalStorageProviderParams.t() | ExOpenAI.Components.OciExternalStorageProviderParams.t()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          project_id: String.t(),
          provider:
            ((ExOpenAI.Components.AwsExternalStorageProviderParams.t()
              | ExOpenAI.Components.AzureExternalStorageProviderParams.t())
             | ExOpenAI.Components.GcpExternalStorageProviderParams.t())
            | ExOpenAI.Components.OciExternalStorageProviderParams.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:project_id) => String.t(),
              required(:provider) =>
                ((ExOpenAI.Components.AwsExternalStorageProviderParams.input()
                  | ExOpenAI.Components.AzureExternalStorageProviderParams.input())
                 | ExOpenAI.Components.GcpExternalStorageProviderParams.input())
                | ExOpenAI.Components.OciExternalStorageProviderParams.input()
            }
  defstruct [:project_id, :provider]
end
