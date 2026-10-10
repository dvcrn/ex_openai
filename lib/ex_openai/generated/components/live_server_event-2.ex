defmodule :"Elixir.ExOpenAI.Components.LiveServerEvent-2" do
  @moduledoc """
  An event sent by the Live API on a primary WebSocket or sideband connection.

  ## Type

  `ExOpenAI.Components.LiveSessionStarted.t() | ExOpenAI.Components.LiveSessionUpdated.t() | ExOpenAI.Components.LiveInputAudioMuted.t() | ExOpenAI.Components.LiveInputAudioUnmuted.t() | ExOpenAI.Components.LiveInstructionsAppended.t() | ExOpenAI.Components.LiveThinkingAppended.t() | ExOpenAI.Components.LiveCommentaryAppended.t() | ExOpenAI.Components.LiveInputAudioAppend.t() | ExOpenAI.Components.LiveOutputAudioDelta.t() | ExOpenAI.Components.LiveInputTranscriptDelta.t() | ExOpenAI.Components.LiveOutputTranscriptDelta.t() | ExOpenAI.Components.LiveDelegationCreated.t() | ExOpenAI.Components.LiveResponseEvent.t() | ExOpenAI.Components.LiveSessionUsageUpdated.t() | ExOpenAI.Components.LiveSessionClosed.t() | ExOpenAI.Components.LiveErrorEvent.t() | ExOpenAI.Components.LiveInfoEvent.t() | ExOpenAI.Components.LiveTransportDTMFReceived.t() | ExOpenAI.Components.LiveTransportDTMFSend.t() | ExOpenAI.Components.LiveTransportRinging.t() | ExOpenAI.Components.LiveTransportAnswered.t() | ExOpenAI.Components.LiveTransportFailed.t()`
  """
  @type t() ::
          ((((((((((((((((((((ExOpenAI.Components.LiveSessionStarted.t()
                              | ExOpenAI.Components.LiveSessionUpdated.t())
                             | ExOpenAI.Components.LiveInputAudioMuted.t())
                            | ExOpenAI.Components.LiveInputAudioUnmuted.t())
                           | ExOpenAI.Components.LiveInstructionsAppended.t())
                          | ExOpenAI.Components.LiveThinkingAppended.t())
                         | ExOpenAI.Components.LiveCommentaryAppended.t())
                        | ExOpenAI.Components.LiveInputAudioAppend.t())
                       | ExOpenAI.Components.LiveOutputAudioDelta.t())
                      | ExOpenAI.Components.LiveInputTranscriptDelta.t())
                     | ExOpenAI.Components.LiveOutputTranscriptDelta.t())
                    | ExOpenAI.Components.LiveDelegationCreated.t())
                   | ExOpenAI.Components.LiveResponseEvent.t())
                  | ExOpenAI.Components.LiveSessionUsageUpdated.t())
                 | ExOpenAI.Components.LiveSessionClosed.t())
                | ExOpenAI.Components.LiveErrorEvent.t())
               | ExOpenAI.Components.LiveInfoEvent.t())
              | ExOpenAI.Components.LiveTransportDTMFReceived.t())
             | ExOpenAI.Components.LiveTransportDTMFSend.t())
            | ExOpenAI.Components.LiveTransportRinging.t())
           | ExOpenAI.Components.LiveTransportAnswered.t())
          | ExOpenAI.Components.LiveTransportFailed.t()
  @type input() ::
          ((((((((((((((((((((ExOpenAI.Components.LiveSessionStarted.input()
                              | ExOpenAI.Components.LiveSessionUpdated.input())
                             | ExOpenAI.Components.LiveInputAudioMuted.input())
                            | ExOpenAI.Components.LiveInputAudioUnmuted.input())
                           | ExOpenAI.Components.LiveInstructionsAppended.input())
                          | ExOpenAI.Components.LiveThinkingAppended.input())
                         | ExOpenAI.Components.LiveCommentaryAppended.input())
                        | ExOpenAI.Components.LiveInputAudioAppend.input())
                       | ExOpenAI.Components.LiveOutputAudioDelta.input())
                      | ExOpenAI.Components.LiveInputTranscriptDelta.input())
                     | ExOpenAI.Components.LiveOutputTranscriptDelta.input())
                    | ExOpenAI.Components.LiveDelegationCreated.input())
                   | ExOpenAI.Components.LiveResponseEvent.input())
                  | ExOpenAI.Components.LiveSessionUsageUpdated.input())
                 | ExOpenAI.Components.LiveSessionClosed.input())
                | ExOpenAI.Components.LiveErrorEvent.input())
               | ExOpenAI.Components.LiveInfoEvent.input())
              | ExOpenAI.Components.LiveTransportDTMFReceived.input())
             | ExOpenAI.Components.LiveTransportDTMFSend.input())
            | ExOpenAI.Components.LiveTransportRinging.input())
           | ExOpenAI.Components.LiveTransportAnswered.input())
          | ExOpenAI.Components.LiveTransportFailed.input()
end
