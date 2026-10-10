defmodule ExOpenAI.Components.LiveSIPTransport do
  use ExOpenAI.Jason

  @moduledoc """
  Place an outbound SIP call using your provider's trunk. Outbound SIP calling must be enabled for your organization. The trunk must support TLS signaling, Opus audio, and SDES-SRTP media. See [Telephony and SIP](https://developers.openai.com/api/docs/guides/voice-sip?api=live#place-an-outbound-call).

  ## Fields

  * `:destination` - **required** - `String.t()`
    Phone number to call in E.164 format. SIP URI destinations are not supported.
    Constraints: pattern: "^\\\\+[1-9][0-9]{1,14}$"

  * `:trunk` - **required** - `ExOpenAI.Components.LiveSIPTrunk.t()`

  * `:type` - **required** - `:sip`
    The transport used for the Live session. Always `sip`.
    Allowed values: `"sip"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          destination: String.t(),
          trunk: ExOpenAI.Components.LiveSIPTrunk.t(),
          type: :sip
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:destination) => String.t(),
              required(:trunk) => ExOpenAI.Components.LiveSIPTrunk.input(),
              required(:type) => :sip | String.t()
            }
  defstruct [:destination, :trunk, :type]
end
