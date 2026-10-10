defmodule ExOpenAI.Components.SafetyCaseNoticeType do
  @moduledoc """
  Module for representing the OpenAI schema SafetyCaseNoticeType.

  ## Type

  `:warning | :deactivation`

  ## Allowed Values

  `"warning"`, `"deactivation"`
  """
  @type t() :: :warning | :deactivation
  @type input() :: (:warning | :deactivation) | String.t()
end
