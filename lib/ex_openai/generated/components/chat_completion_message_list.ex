defmodule ExOpenAI.Components.ChatCompletionMessageList do
  use ExOpenAI.Jason

  @moduledoc """
  An object representing a list of chat completion messages.


  ## Fields

  * `:data` - **required** - `list(%{ required(:content) => String.t() | nil, required(:content_parts) => list(%{ optional(:file) => %{ optional(:file_data) => String.t() | nil, optional(:file_id) => String.t() | nil, optional(:filename) => String.t() | nil } | nil, optional(:image_url) => %{optional(:detail) => String.t() | nil, required(:url) => String.t()} | nil, optional(:input_audio) => %{required(:data) => String.t(), required(:format) => String.t()} | nil, optional(:text) => String.t() | nil, required(:type) => :text | :image_url | :input_audio | :file }) | nil, required(:id) => String.t(), optional(:name) => String.t() | nil, required(:role) => :user | :assistant | :tool | :system | :function | :developer })`
    An array of chat completion message objects.

  * `:first_id` - **required** - `String.t() | nil`
    The identifier of the first chat message in the data array.

  * `:has_more` - **required** - `boolean()`
    Indicates whether there are more chat messages available.

  * `:last_id` - **required** - `String.t() | nil`
    The identifier of the last chat message in the data array.

  * `:object` - **required** - `:list`
    The type of this object. It is always set to "list".
    Allowed values: `"list"`
    Default: `"list"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          data:
            list(%{
              required(:content) => String.t() | nil,
              required(:content_parts) =>
                list(%{
                  optional(:file) =>
                    %{
                      optional(:file_data) => String.t() | nil,
                      optional(:file_id) => String.t() | nil,
                      optional(:filename) => String.t() | nil
                    }
                    | nil,
                  optional(:image_url) =>
                    %{optional(:detail) => String.t() | nil, required(:url) => String.t()} | nil,
                  optional(:input_audio) =>
                    %{required(:data) => String.t(), required(:format) => String.t()} | nil,
                  optional(:text) => String.t() | nil,
                  required(:type) => ((:text | :image_url) | :input_audio) | :file
                })
                | nil,
              required(:id) => String.t(),
              optional(:name) => String.t() | nil,
              required(:role) =>
                ((((:user | :assistant) | :tool) | :system) | :function) | :developer
            }),
          first_id: String.t() | nil,
          has_more: boolean(),
          last_id: String.t() | nil,
          object: :list
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:data) =>
                list(%{
                  required(:content) => String.t() | nil,
                  required(:content_parts) =>
                    list(%{
                      optional(:file) =>
                        %{
                          optional(:file_data) => String.t() | nil,
                          optional(:file_id) => String.t() | nil,
                          optional(:filename) => String.t() | nil
                        }
                        | nil,
                      optional(:image_url) =>
                        %{optional(:detail) => String.t() | nil, required(:url) => String.t()}
                        | nil,
                      optional(:input_audio) =>
                        %{required(:data) => String.t(), required(:format) => String.t()} | nil,
                      optional(:text) => String.t() | nil,
                      required(:type) =>
                        (((:text | :image_url) | :input_audio) | :file) | String.t()
                    })
                    | nil,
                  required(:id) => String.t(),
                  optional(:name) => String.t() | nil,
                  required(:role) =>
                    (((((:user | :assistant) | :tool) | :system) | :function) | :developer)
                    | String.t()
                }),
              required(:first_id) => String.t() | nil,
              required(:has_more) => boolean(),
              required(:last_id) => String.t() | nil,
              required(:object) => :list | String.t()
            }
  defstruct [:data, :first_id, :has_more, :last_id, :object]
end
