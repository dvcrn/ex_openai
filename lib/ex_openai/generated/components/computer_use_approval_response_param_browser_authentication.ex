defmodule ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserAuthentication do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalResponseParamBrowserAuthentication.

  ## Type

  `ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserAuthenticationSubmitParam.t() | ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserAuthenticationCancelParam.t()`
  """
  @type t() :: %{__struct__: __MODULE__, type: :browser_authentication}
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() :: t() | %{required(:type) => :browser_authentication | String.t()}
  defstruct [:type]
end
