defmodule ExOpenAI.Components.LiveForkClientEvent do
  @moduledoc """
  Client events for a Live fork WebSocket. First send session.start with an overrides object (which may be empty), then wait for session.started before sending other commands. The model and conversation are inherited from the stored session.

  ## Type

  `ExOpenAI.Components.LiveForkSessionStartEvent.t() | ExOpenAI.Components.LiveSessionUpdateParam.t() | ExOpenAI.Components.LiveInputAudioAppendEvent.t() | ExOpenAI.Components.LiveInputAudioMuteParam.t() | ExOpenAI.Components.LiveInputAudioUnmuteParam.t() | ExOpenAI.Components.LiveInstructionsAppendParam.t() | ExOpenAI.Components.LiveThinkingAppendParam.t() | ExOpenAI.Components.LiveCommentaryAppendParam.t() | ExOpenAI.Components.LiveResponseItemCreateParam.t() | ExOpenAI.Components.LiveResponseCreateParam.t() | ExOpenAI.Components.LiveSessionCloseParam.t()`
  """
  @type t() ::
          (((((((((ExOpenAI.Components.LiveForkSessionStartEvent.t()
                   | ExOpenAI.Components.LiveSessionUpdateParam.t())
                  | ExOpenAI.Components.LiveInputAudioAppendEvent.t())
                 | ExOpenAI.Components.LiveInputAudioMuteParam.t())
                | ExOpenAI.Components.LiveInputAudioUnmuteParam.t())
               | ExOpenAI.Components.LiveInstructionsAppendParam.t())
              | ExOpenAI.Components.LiveThinkingAppendParam.t())
             | ExOpenAI.Components.LiveCommentaryAppendParam.t())
            | ExOpenAI.Components.LiveResponseItemCreateParam.t())
           | ExOpenAI.Components.LiveResponseCreateParam.t())
          | ExOpenAI.Components.LiveSessionCloseParam.t()
  @type input() ::
          (((((((((ExOpenAI.Components.LiveForkSessionStartEvent.input()
                   | ExOpenAI.Components.LiveSessionUpdateParam.input())
                  | ExOpenAI.Components.LiveInputAudioAppendEvent.input())
                 | ExOpenAI.Components.LiveInputAudioMuteParam.input())
                | ExOpenAI.Components.LiveInputAudioUnmuteParam.input())
               | ExOpenAI.Components.LiveInstructionsAppendParam.input())
              | ExOpenAI.Components.LiveThinkingAppendParam.input())
             | ExOpenAI.Components.LiveCommentaryAppendParam.input())
            | ExOpenAI.Components.LiveResponseItemCreateParam.input())
           | ExOpenAI.Components.LiveResponseCreateParam.input())
          | ExOpenAI.Components.LiveSessionCloseParam.input()
end
