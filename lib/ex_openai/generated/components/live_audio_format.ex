defmodule ExOpenAI.Components.LiveAudioFormat do
  @moduledoc """
  Audio encoding and sample rate for audio sent and received over a Live WebSocket connection. WebRTC and SIP negotiate their media format separately.

  ## Type

  `ExOpenAI.Components.LiveSessionAudioFormatPCMParam.t() | ExOpenAI.Components.LiveSessionAudioFormatPCMUParam.t() | ExOpenAI.Components.LiveSessionAudioFormatPCMAParam.t()`
  """
  @type t() ::
          (ExOpenAI.Components.LiveSessionAudioFormatPCMParam.t()
           | ExOpenAI.Components.LiveSessionAudioFormatPCMUParam.t())
          | ExOpenAI.Components.LiveSessionAudioFormatPCMAParam.t()
  @type input() ::
          (ExOpenAI.Components.LiveSessionAudioFormatPCMParam.input()
           | ExOpenAI.Components.LiveSessionAudioFormatPCMUParam.input())
          | ExOpenAI.Components.LiveSessionAudioFormatPCMAParam.input()
end
