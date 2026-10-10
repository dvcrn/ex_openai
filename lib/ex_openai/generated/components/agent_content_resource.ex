defmodule ExOpenAI.Components.AgentContentResource do
  @moduledoc """
  A plaintext or encrypted content part exchanged between agents.

  ## Type

  `ExOpenAI.Components.OutputTextResource.t() | ExOpenAI.Components.EncryptedContentResource.t()`
  """
  @type t() ::
          ExOpenAI.Components.OutputTextResource.t()
          | ExOpenAI.Components.EncryptedContentResource.t()
  @type input() ::
          ExOpenAI.Components.OutputTextResource.input()
          | ExOpenAI.Components.EncryptedContentResource.input()
end
