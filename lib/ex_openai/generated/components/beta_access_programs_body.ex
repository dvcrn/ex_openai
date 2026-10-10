defmodule ExOpenAI.Components.BetaAccessProgramsBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema BetaAccessProgramsBody.

  ## Fields

  * `:cyber` - **required** - `ExOpenAI.Components.BetaCyberAccessProgramEnum.t()`
    The effective Cyber access program used for this response.
  """
  @type t() :: %{
          __struct__: __MODULE__,
          cyber: ExOpenAI.Components.BetaCyberAccessProgramEnum.t()
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t() | %{required(:cyber) => ExOpenAI.Components.BetaCyberAccessProgramEnum.input()}
  defstruct [:cyber]
end
