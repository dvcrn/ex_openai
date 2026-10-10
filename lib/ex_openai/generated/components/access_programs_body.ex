defmodule ExOpenAI.Components.AccessProgramsBody do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema AccessProgramsBody.

  ## Fields

  * `:cyber` - **required** - `ExOpenAI.Components.CyberAccessProgramEnum.t()`
    The effective Cyber access program used for this response.
  """
  @type t() :: %{__struct__: __MODULE__, cyber: ExOpenAI.Components.CyberAccessProgramEnum.t()}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:cyber) => ExOpenAI.Components.CyberAccessProgramEnum.input()}
  defstruct [:cyber]
end
