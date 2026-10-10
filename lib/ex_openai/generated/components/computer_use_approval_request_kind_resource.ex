defmodule ExOpenAI.Components.ComputerUseApprovalRequestKindResource do
  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalRequestKindResource.

  ## Type

  `ExOpenAI.Components.ComputerUseApprovalRequestKindResourceBrowserAuthentication.t() | ExOpenAI.Components.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.t()`
  """
  @type t() ::
          ExOpenAI.Components.ComputerUseApprovalRequestKindResourceBrowserAuthentication.t()
          | ExOpenAI.Components.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.t()
  @type input() ::
          ExOpenAI.Components.ComputerUseApprovalRequestKindResourceBrowserAuthentication.input()
          | ExOpenAI.Components.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.input()
end
