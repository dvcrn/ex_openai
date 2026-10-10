defmodule ExOpenAI.Components.ComputerUseApprovalResponseKindResource do
  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalResponseKindResource.

  ## Type

  `ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.t() | ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.t()`
  """
  @type t() ::
          ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.t()
          | ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.t()
  @type input() ::
          ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.input()
          | ExOpenAI.Components.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.input()
end
