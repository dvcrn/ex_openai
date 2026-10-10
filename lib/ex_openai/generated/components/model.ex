defmodule ExOpenAI.Components.Model do
  use ExOpenAI.Jason

  @moduledoc """
  Describes an OpenAI model offering that can be used with the API.

  ## Type

  `any()`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created: integer(),
          id: String.t(),
          object: :model,
          owned_by: String.t(),
          shutdown_date: (String.t() | nil) | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created) => integer(),
              required(:id) => String.t(),
              required(:object) => :model | String.t(),
              required(:owned_by) => String.t(),
              optional(:shutdown_date) => String.t() | nil
            }
  defstruct [:created, :id, :object, :owned_by, :shutdown_date]
end
