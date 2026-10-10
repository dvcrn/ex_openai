defmodule ExOpenAI.Components.LiveSidebandClientEvent do
  @moduledoc """
  Client events accepted by an attached Live sideband WebSocket. The session is already started; send audio over the primary connection.

  ## Type

  `ExOpenAI.Components.LiveSessionUpdateParam.t() | ExOpenAI.Components.LiveInputAudioMuteParam.t() | ExOpenAI.Components.LiveInputAudioUnmuteParam.t() | ExOpenAI.Components.LiveInstructionsAppendParam.t() | ExOpenAI.Components.LiveThinkingAppendParam.t() | ExOpenAI.Components.LiveCommentaryAppendParam.t() | ExOpenAI.Components.LiveResponseItemCreateParam.t() | ExOpenAI.Components.LiveResponseCreateParam.t() | ExOpenAI.Components.LiveSessionCloseParam.t()`
  """
  @type t() ::
          (((((((ExOpenAI.Components.LiveSessionUpdateParam.t()
                 | ExOpenAI.Components.LiveInputAudioMuteParam.t())
                | ExOpenAI.Components.LiveInputAudioUnmuteParam.t())
               | ExOpenAI.Components.LiveInstructionsAppendParam.t())
              | ExOpenAI.Components.LiveThinkingAppendParam.t())
             | ExOpenAI.Components.LiveCommentaryAppendParam.t())
            | ExOpenAI.Components.LiveResponseItemCreateParam.t())
           | ExOpenAI.Components.LiveResponseCreateParam.t())
          | ExOpenAI.Components.LiveSessionCloseParam.t()
  @type input() ::
          (((((((ExOpenAI.Components.LiveSessionUpdateParam.input()
                 | ExOpenAI.Components.LiveInputAudioMuteParam.input())
                | ExOpenAI.Components.LiveInputAudioUnmuteParam.input())
               | ExOpenAI.Components.LiveInstructionsAppendParam.input())
              | ExOpenAI.Components.LiveThinkingAppendParam.input())
             | ExOpenAI.Components.LiveCommentaryAppendParam.input())
            | ExOpenAI.Components.LiveResponseItemCreateParam.input())
           | ExOpenAI.Components.LiveResponseCreateParam.input())
          | ExOpenAI.Components.LiveSessionCloseParam.input()
end
