defmodule ExOpenAI.Components.LiveLocalEnvironmentParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveLocalEnvironmentParam.

  ## Fields

  * `:skills` - **optional** - `list(ExOpenAI.Components.LiveLocalSkillParam.t()) | nil`

  * `:type` - **required** - `:local`
    Use a local computer environment.
    Allowed values: `"local"`
    Default: `"local"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          skills: (list(ExOpenAI.Components.LiveLocalSkillParam.t()) | nil) | nil,
          type: :local
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:skills) => list(ExOpenAI.Components.LiveLocalSkillParam.input()) | nil,
              required(:type) => :local | String.t()
            }
  defstruct [:skills, :type]
end
