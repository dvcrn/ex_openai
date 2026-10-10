defmodule ExOpenAI.Components.LiveSIPTrunk do
  use ExOpenAI.Jason

  @moduledoc """
  SIP trunk configuration supplied for this call. Keep trunk credentials on your server. The creation response does not return this configuration.

  ## Fields

  * `:auth` - **required** - `ExOpenAI.Components.LiveSIPTrunkAuth.t()`

  * `:caller_number` - **required** - `String.t()`
    Caller phone number in E.164 format to use in the SIP From header.
    Constraints: pattern: "^\\\\+[1-9][0-9]{1,14}$"

  * `:provider_url` - **required** - `String.t()`
    Provider endpoint in the form `sips:host[:port][;transport=tcp]`. The default port is 5061. IPv6 addresses must be bracketed. TLS signaling is required; plaintext SIP is not supported. Do not include userinfo, a path, URI headers, or other URI parameters. Local hostnames and literal private, loopback, link-local, unspecified, multicast, and broadcast IP addresses are rejected.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          auth: ExOpenAI.Components.LiveSIPTrunkAuth.t(),
          caller_number: String.t(),
          provider_url: String.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:auth) => ExOpenAI.Components.LiveSIPTrunkAuth.input(),
              required(:caller_number) => String.t(),
              required(:provider_url) => String.t()
            }
  defstruct [:auth, :caller_number, :provider_url]
end
