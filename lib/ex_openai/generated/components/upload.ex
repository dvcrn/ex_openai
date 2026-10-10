defmodule ExOpenAI.Components.Upload do
  use ExOpenAI.Jason

  @moduledoc """
  The Upload object can accept byte chunks in the form of Parts.


  ## Fields

  * `:bytes` - **required** - `integer()`
    The intended number of bytes to be uploaded.

  * `:created_at` - **required** - `integer()`
    The Unix timestamp (in seconds) for when the Upload was created.
    Format: `unixtime`

  * `:expires_at` - **required** - `integer()`
    The Unix timestamp (in seconds) for when the Upload will expire.
    Format: `unixtime`

  * `:file` - **optional** - `ExOpenAI.Components.OpenAIFile.t() | nil`
    The ready File object after the Upload is completed.

  * `:filename` - **required** - `String.t()`
    The name of the file to be uploaded.

  * `:id` - **required** - `String.t()`
    The Upload unique identifier, which can be referenced in API endpoints.

  * `:object` - **optional** - `:upload`
    The object type, which is always "upload".
    Allowed values: `"upload"`

  * `:purpose` - **required** - `String.t()`
    The intended purpose of the file. [Please refer here](https://developers.openai.com/api/reference/resources/files#%28resource%29%20files%20%3E%20%28model%29%20file_object%20%3E%20%28schema%29%20%3E%20%28property%29%20purpose) for acceptable values.

  * `:status` - **required** - `:pending | :completed | :cancelled | :expired`
    The status of the Upload.
    Allowed values: `"pending"`, `"completed"`, `"cancelled"`, `"expired"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          bytes: integer(),
          created_at: integer(),
          expires_at: integer(),
          file: (ExOpenAI.Components.OpenAIFile.t() | nil) | nil,
          filename: String.t(),
          id: String.t(),
          object: :upload | nil,
          purpose: String.t(),
          status: ((:pending | :completed) | :cancelled) | :expired
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:bytes) => integer(),
              required(:created_at) => integer(),
              required(:expires_at) => integer(),
              optional(:file) => ExOpenAI.Components.OpenAIFile.input() | nil,
              required(:filename) => String.t(),
              required(:id) => String.t(),
              optional(:object) => :upload | String.t(),
              required(:purpose) => String.t(),
              required(:status) =>
                (((:pending | :completed) | :cancelled) | :expired) | String.t()
            }
  defstruct [:bytes, :created_at, :expires_at, :file, :filename, :id, :object, :purpose, :status]
end
