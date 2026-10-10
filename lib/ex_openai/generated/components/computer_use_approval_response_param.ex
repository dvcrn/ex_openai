defmodule ExOpenAI.Components.ComputerUseApprovalResponseParam do
  @moduledoc """
  Module for representing the OpenAI schema ComputerUseApprovalResponseParam.

  ## Type

  `ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserAuthentication.t() | ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserOriginAccessParam.t()`
  """
  @type t() ::
          ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserAuthentication.t()
          | ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserOriginAccessParam.t()
  @type input() ::
          ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserAuthentication.input()
          | ExOpenAI.Components.ComputerUseApprovalResponseParamBrowserOriginAccessParam.input()
end
