defmodule ExOpenAI.Components.LiveSIPTrunkAuth do
  use ExOpenAI.Jason

  @moduledoc """
  Credentials for SIP Digest authentication with your trunk provider.

  ## Fields

  * `:password` - **required** - `String.t()`
    Provider password. Must be at most 4096 bytes and contain no CR, LF, or NUL.
    Constraints: minLength: 1

  * `:type` - **required** - `:digest`
    Use `digest` for SIP Digest authentication. Handles 401 and 407 challenges.
    Allowed values: `"digest"`

  * `:username` - **required** - `String.t()`
    Provider username. Must contain a non-whitespace character, be at most 256 bytes, and contain no CR, LF, or NUL.
    Constraints: minLength: 1
  """
  @type t() :: %{
          __struct__: __MODULE__,
          password: String.t(),
          type: :digest,
          username: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:password) => String.t(),
              required(:type) => :digest | String.t(),
              required(:username) => String.t()
            }
  defstruct [:password, :type, :username]
end
