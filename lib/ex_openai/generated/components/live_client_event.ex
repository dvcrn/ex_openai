defmodule ExOpenAI.Components.LiveClientEvent do
  @moduledoc """
  Client events for Live. Initialize a primary WebSocket with session.start and wait for session.started. WebRTC creation already starts the session. Audio append is primary WebSocket-only. See the [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting) before writing frontend instructions and delegation policies.

  ## Type

  `ExOpenAI.Components.LiveSessionStartEvent.t() | ExOpenAI.Components.LiveSessionUpdateParam.t() | ExOpenAI.Components.LiveInputAudioAppendEvent.t() | ExOpenAI.Components.LiveInputAudioMuteParam.t() | ExOpenAI.Components.LiveInputAudioUnmuteParam.t() | ExOpenAI.Components.LiveInstructionsAppendParam.t() | ExOpenAI.Components.LiveThinkingAppendParam.t() | ExOpenAI.Components.LiveCommentaryAppendParam.t() | ExOpenAI.Components.LiveResponseItemCreateParam.t() | ExOpenAI.Components.LiveResponseCreateParam.t() | ExOpenAI.Components.LiveSessionCloseParam.t()`
  """
  @type t() ::
          (((((((((ExOpenAI.Components.LiveSessionStartEvent.t()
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
          (((((((((ExOpenAI.Components.LiveSessionStartEvent.input()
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
