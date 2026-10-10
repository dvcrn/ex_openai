defmodule :"Elixir.ExOpenAI.Components.provider" do
  @moduledoc """
  Module for representing the OpenAI schema provider.

  ## Type

  `ExOpenAI.Components.AwsExternalStorageProviderResponse.t() | ExOpenAI.Components.AzureExternalStorageProviderResponse.t() | ExOpenAI.Components.GcpExternalStorageProviderResponse.t() | ExOpenAI.Components.OciExternalStorageProviderResponse.t()`
  """
  @type t() ::
          ((ExOpenAI.Components.AwsExternalStorageProviderResponse.t()
            | ExOpenAI.Components.AzureExternalStorageProviderResponse.t())
           | ExOpenAI.Components.GcpExternalStorageProviderResponse.t())
          | ExOpenAI.Components.OciExternalStorageProviderResponse.t()
  @type input() ::
          ((ExOpenAI.Components.AwsExternalStorageProviderResponse.input()
            | ExOpenAI.Components.AzureExternalStorageProviderResponse.input())
           | ExOpenAI.Components.GcpExternalStorageProviderResponse.input())
          | ExOpenAI.Components.OciExternalStorageProviderResponse.input()
end
