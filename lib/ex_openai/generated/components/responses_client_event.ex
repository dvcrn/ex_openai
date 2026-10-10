defmodule ExOpenAI.Components.ResponsesClientEvent do
  @moduledoc """
  Client events accepted by the Responses WebSocket server.


  ## Type

  `ExOpenAI.Components.ResponsesClientEventResponseCreate.t() | ExOpenAI.Components.ResponseSteerEvent.t()`
  """
  @type t() ::
          ExOpenAI.Components.ResponsesClientEventResponseCreate.t()
          | ExOpenAI.Components.ResponseSteerEvent.t()
  @type input() ::
          ExOpenAI.Components.ResponsesClientEventResponseCreate.input()
          | ExOpenAI.Components.ResponseSteerEvent.input()
end
