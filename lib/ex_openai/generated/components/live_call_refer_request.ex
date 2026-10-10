defmodule ExOpenAI.Components.LiveCallReferRequest do
  use ExOpenAI.Jason

  @moduledoc """
  Parameters used to transfer a Live SIP call to another destination.

  ## Fields

  * `:target_uri` - **required** - `:"Elixir.ExOpenAI.Components.target_uri".t()`
    Nonblank URI for the SIP Refer-To header, such as tel:+14155550123 or sip:agent@example.com.
    Constraints: minLength: 1, pattern: "\\\\S"
  """
  @type t() :: %{__struct__: __MODULE__, target_uri: :"Elixir.ExOpenAI.Components.target_uri".t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:target_uri) => :"Elixir.ExOpenAI.Components.target_uri".input()}
  defstruct [:target_uri]
end
