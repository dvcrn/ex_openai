defmodule ExOpenAI.Components.BetaResponsesServerEvent do
  @moduledoc """
  Server events emitted by the Responses WebSocket server.


  ## Type

  `%{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:delta) => String.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:delta) => String.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.transcript.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.transcript.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call_code.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:code) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call_code.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call.completed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call.in_progress" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call.interpreting" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.compaction.compacting" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:response) => ExOpenAI.Components.BetaResponse.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.completed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => ExOpenAI.Components.BetaOutputContent.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.content_part.added" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => ExOpenAI.Components.BetaOutputContent.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.content_part.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:response) => ExOpenAI.Components.BetaResponse.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.created" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.file_search_call.completed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.file_search_call.in_progress" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.file_search_call.searching" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.function_call_arguments.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:arguments) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.function_call_arguments.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t(), required(:command) => String.t(), required(:command_index) => integer(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_command.added" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t(), required(:command_index) => integer(), required(:delta) => String.t(), optional(:obfuscation) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_command.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t(), required(:command) => String.t(), required(:command_index) => integer(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_command.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t(), required(:command_index) => integer(), required(:delta) => ExOpenAI.Components.BetaShellCallOutputDelta.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_output_content.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t(), required(:command_index) => integer(), required(:item_id) => String.t(), required(:output) => list(ExOpenAI.Components.BetaFunctionShellCallOutputContent.t()), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_output_content.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:response) => ExOpenAI.Components.BetaResponse.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.in_progress" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:response) => ExOpenAI.Components.BetaResponse.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.failed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:response) => ExOpenAI.Components.BetaResponse.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.incomplete" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item) => ExOpenAI.Components.BetaOutputItem.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_item.added" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item) => ExOpenAI.Components.BetaOutputItem.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_item.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => %{required(:text) => String.t(), required(:type) => :summary_text}, required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:type) => :"response.reasoning_summary_part.added" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => %{required(:text) => String.t(), required(:type) => :summary_text}, required(:sequence_number) => integer(), optional(:status) => :incomplete, optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:type) => :"response.reasoning_summary_part.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:type) => :"response.reasoning_summary_text.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:text) => String.t(), required(:type) => :"response.reasoning_summary_text.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.reasoning_text.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:text) => String.t(), required(:type) => :"response.reasoning_text.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.refusal.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:refusal) => String.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.refusal.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:delta) => String.t(), required(:item_id) => String.t(), required(:logprobs) => list(ExOpenAI.Components.BetaResponseLogProb.t()), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_text.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:content_index) => integer(), required(:item_id) => String.t(), required(:logprobs) => list(ExOpenAI.Components.BetaResponseLogProb.t()), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:text) => String.t(), required(:type) => :"response.output_text.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.web_search_call.completed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.web_search_call.in_progress" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.web_search_call.searching" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.completed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.generating" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.in_progress" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, optional(:background) => String.t(), required(:item_id) => String.t(), optional(:output_format) => String.t(), required(:output_index) => integer(), required(:partial_image_b64) => String.t(), required(:partial_image_index) => integer(), optional(:quality) => String.t(), required(:sequence_number) => integer(), optional(:size) => String.t(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.partial_image" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call_arguments.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:arguments) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call_arguments.done" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call.completed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call.failed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call.in_progress" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_list_tools.completed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_list_tools.failed" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_list_tools.in_progress" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:annotation) => ExOpenAI.Components.BetaAnnotation.t() | nil, required(:annotation_index) => integer(), required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_text.annotation.added" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:response) => ExOpenAI.Components.BetaResponse.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.queued" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.custom_tool_call_input.delta" } | %{ optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil, required(:input) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.custom_tool_call_input.done" } | ExOpenAI.Components.BetaResponseWsError.t() | ExOpenAI.Components.BetaResponseSteerAcceptedEvent.t() | ExOpenAI.Components.BetaResponseSteerPendingEvent.t() | ExOpenAI.Components.BetaResponseSteerFailedEvent.t() | ExOpenAI.Components.BetaResponseInjectCreatedEvent.t() | ExOpenAI.Components.BetaResponseInjectFailedEvent.t()`
  """
  @type t() ::
          ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((%{
                                                                          optional(:agent) =>
                                                                            ExOpenAI.Components.BetaAgentTag.t()
                                                                            | nil,
                                                                          required(:delta) =>
                                                                            String.t(),
                                                                          required(
                                                                            :sequence_number
                                                                          ) => integer(),
                                                                          optional(:stream_id) =>
                                                                            String.t(),
                                                                          required(:type) =>
                                                                            :"response.audio.delta"
                                                                        }
                                                                        | %{
                                                                            optional(:agent) =>
                                                                              ExOpenAI.Components.BetaAgentTag.t()
                                                                              | nil,
                                                                            required(
                                                                              :sequence_number
                                                                            ) => integer(),
                                                                            optional(:stream_id) =>
                                                                              String.t(),
                                                                            required(:type) =>
                                                                              :"response.audio.done"
                                                                          })
                                                                       | %{
                                                                           optional(:agent) =>
                                                                             ExOpenAI.Components.BetaAgentTag.t()
                                                                             | nil,
                                                                           required(:delta) =>
                                                                             String.t(),
                                                                           required(
                                                                             :sequence_number
                                                                           ) => integer(),
                                                                           optional(:stream_id) =>
                                                                             String.t(),
                                                                           required(:type) =>
                                                                             :"response.audio.transcript.delta"
                                                                         })
                                                                      | %{
                                                                          optional(:agent) =>
                                                                            ExOpenAI.Components.BetaAgentTag.t()
                                                                            | nil,
                                                                          required(
                                                                            :sequence_number
                                                                          ) => integer(),
                                                                          optional(:stream_id) =>
                                                                            String.t(),
                                                                          required(:type) =>
                                                                            :"response.audio.transcript.done"
                                                                        })
                                                                     | %{
                                                                         optional(:agent) =>
                                                                           ExOpenAI.Components.BetaAgentTag.t()
                                                                           | nil,
                                                                         required(:delta) =>
                                                                           String.t(),
                                                                         required(:item_id) =>
                                                                           String.t(),
                                                                         required(:output_index) =>
                                                                           integer(),
                                                                         required(
                                                                           :sequence_number
                                                                         ) => integer(),
                                                                         optional(:stream_id) =>
                                                                           String.t(),
                                                                         required(:type) =>
                                                                           :"response.code_interpreter_call_code.delta"
                                                                       })
                                                                    | %{
                                                                        optional(:agent) =>
                                                                          ExOpenAI.Components.BetaAgentTag.t()
                                                                          | nil,
                                                                        required(:code) =>
                                                                          String.t(),
                                                                        required(:item_id) =>
                                                                          String.t(),
                                                                        required(:output_index) =>
                                                                          integer(),
                                                                        required(:sequence_number) =>
                                                                          integer(),
                                                                        optional(:stream_id) =>
                                                                          String.t(),
                                                                        required(:type) =>
                                                                          :"response.code_interpreter_call_code.done"
                                                                      })
                                                                   | %{
                                                                       optional(:agent) =>
                                                                         ExOpenAI.Components.BetaAgentTag.t()
                                                                         | nil,
                                                                       required(:item_id) =>
                                                                         String.t(),
                                                                       required(:output_index) =>
                                                                         integer(),
                                                                       required(:sequence_number) =>
                                                                         integer(),
                                                                       optional(:stream_id) =>
                                                                         String.t(),
                                                                       required(:type) =>
                                                                         :"response.code_interpreter_call.completed"
                                                                     })
                                                                  | %{
                                                                      optional(:agent) =>
                                                                        ExOpenAI.Components.BetaAgentTag.t()
                                                                        | nil,
                                                                      required(:item_id) =>
                                                                        String.t(),
                                                                      required(:output_index) =>
                                                                        integer(),
                                                                      required(:sequence_number) =>
                                                                        integer(),
                                                                      optional(:stream_id) =>
                                                                        String.t(),
                                                                      required(:type) =>
                                                                        :"response.code_interpreter_call.in_progress"
                                                                    })
                                                                 | %{
                                                                     optional(:agent) =>
                                                                       ExOpenAI.Components.BetaAgentTag.t()
                                                                       | nil,
                                                                     required(:item_id) =>
                                                                       String.t(),
                                                                     required(:output_index) =>
                                                                       integer(),
                                                                     required(:sequence_number) =>
                                                                       integer(),
                                                                     optional(:stream_id) =>
                                                                       String.t(),
                                                                     required(:type) =>
                                                                       :"response.code_interpreter_call.interpreting"
                                                                   })
                                                                | %{
                                                                    optional(:agent) =>
                                                                      ExOpenAI.Components.BetaAgentTag.t(),
                                                                    required(:item_id) =>
                                                                      String.t(),
                                                                    required(:output_index) =>
                                                                      integer(),
                                                                    required(:sequence_number) =>
                                                                      integer(),
                                                                    optional(:stream_id) =>
                                                                      String.t(),
                                                                    required(:type) =>
                                                                      :"response.compaction.compacting"
                                                                  })
                                                               | %{
                                                                   optional(:agent) =>
                                                                     ExOpenAI.Components.BetaAgentTag.t()
                                                                     | nil,
                                                                   required(:response) =>
                                                                     ExOpenAI.Components.BetaResponse.t(),
                                                                   required(:sequence_number) =>
                                                                     integer(),
                                                                   optional(:stream_id) =>
                                                                     String.t(),
                                                                   required(:type) =>
                                                                     :"response.completed"
                                                                 })
                                                              | %{
                                                                  optional(:agent) =>
                                                                    ExOpenAI.Components.BetaAgentTag.t()
                                                                    | nil,
                                                                  required(:content_index) =>
                                                                    integer(),
                                                                  required(:item_id) =>
                                                                    String.t(),
                                                                  required(:output_index) =>
                                                                    integer(),
                                                                  required(:part) =>
                                                                    ExOpenAI.Components.BetaOutputContent.t(),
                                                                  required(:sequence_number) =>
                                                                    integer(),
                                                                  optional(:stream_id) =>
                                                                    String.t(),
                                                                  required(:type) =>
                                                                    :"response.content_part.added"
                                                                })
                                                             | %{
                                                                 optional(:agent) =>
                                                                   ExOpenAI.Components.BetaAgentTag.t()
                                                                   | nil,
                                                                 required(:content_index) =>
                                                                   integer(),
                                                                 required(:item_id) => String.t(),
                                                                 required(:output_index) =>
                                                                   integer(),
                                                                 required(:part) =>
                                                                   ExOpenAI.Components.BetaOutputContent.t(),
                                                                 required(:sequence_number) =>
                                                                   integer(),
                                                                 optional(:stream_id) =>
                                                                   String.t(),
                                                                 required(:type) =>
                                                                   :"response.content_part.done"
                                                               })
                                                            | %{
                                                                optional(:agent) =>
                                                                  ExOpenAI.Components.BetaAgentTag.t()
                                                                  | nil,
                                                                required(:response) =>
                                                                  ExOpenAI.Components.BetaResponse.t(),
                                                                required(:sequence_number) =>
                                                                  integer(),
                                                                optional(:stream_id) =>
                                                                  String.t(),
                                                                required(:type) =>
                                                                  :"response.created"
                                                              })
                                                           | %{
                                                               optional(:agent) =>
                                                                 ExOpenAI.Components.BetaAgentTag.t()
                                                                 | nil,
                                                               required(:item_id) => String.t(),
                                                               required(:output_index) =>
                                                                 integer(),
                                                               required(:sequence_number) =>
                                                                 integer(),
                                                               optional(:stream_id) => String.t(),
                                                               required(:type) =>
                                                                 :"response.file_search_call.completed"
                                                             })
                                                          | %{
                                                              optional(:agent) =>
                                                                ExOpenAI.Components.BetaAgentTag.t()
                                                                | nil,
                                                              required(:item_id) => String.t(),
                                                              required(:output_index) =>
                                                                integer(),
                                                              required(:sequence_number) =>
                                                                integer(),
                                                              optional(:stream_id) => String.t(),
                                                              required(:type) =>
                                                                :"response.file_search_call.in_progress"
                                                            })
                                                         | %{
                                                             optional(:agent) =>
                                                               ExOpenAI.Components.BetaAgentTag.t()
                                                               | nil,
                                                             required(:item_id) => String.t(),
                                                             required(:output_index) => integer(),
                                                             required(:sequence_number) =>
                                                               integer(),
                                                             optional(:stream_id) => String.t(),
                                                             required(:type) =>
                                                               :"response.file_search_call.searching"
                                                           })
                                                        | %{
                                                            optional(:agent) =>
                                                              ExOpenAI.Components.BetaAgentTag.t()
                                                              | nil,
                                                            required(:delta) => String.t(),
                                                            required(:item_id) => String.t(),
                                                            required(:output_index) => integer(),
                                                            required(:sequence_number) =>
                                                              integer(),
                                                            optional(:stream_id) => String.t(),
                                                            required(:type) =>
                                                              :"response.function_call_arguments.delta"
                                                          })
                                                       | %{
                                                           optional(:agent) =>
                                                             ExOpenAI.Components.BetaAgentTag.t()
                                                             | nil,
                                                           required(:arguments) => String.t(),
                                                           required(:item_id) => String.t(),
                                                           required(:output_index) => integer(),
                                                           required(:sequence_number) =>
                                                             integer(),
                                                           optional(:stream_id) => String.t(),
                                                           required(:type) =>
                                                             :"response.function_call_arguments.done"
                                                         })
                                                      | %{
                                                          optional(:agent) =>
                                                            ExOpenAI.Components.BetaAgentTag.t(),
                                                          required(:command) => String.t(),
                                                          required(:command_index) => integer(),
                                                          required(:output_index) => integer(),
                                                          required(:sequence_number) => integer(),
                                                          optional(:stream_id) => String.t(),
                                                          required(:type) =>
                                                            :"response.shell_call_command.added"
                                                        })
                                                     | %{
                                                         optional(:agent) =>
                                                           ExOpenAI.Components.BetaAgentTag.t(),
                                                         required(:command_index) => integer(),
                                                         required(:delta) => String.t(),
                                                         optional(:obfuscation) => String.t(),
                                                         required(:output_index) => integer(),
                                                         required(:sequence_number) => integer(),
                                                         optional(:stream_id) => String.t(),
                                                         required(:type) =>
                                                           :"response.shell_call_command.delta"
                                                       })
                                                    | %{
                                                        optional(:agent) =>
                                                          ExOpenAI.Components.BetaAgentTag.t(),
                                                        required(:command) => String.t(),
                                                        required(:command_index) => integer(),
                                                        required(:output_index) => integer(),
                                                        required(:sequence_number) => integer(),
                                                        optional(:stream_id) => String.t(),
                                                        required(:type) =>
                                                          :"response.shell_call_command.done"
                                                      })
                                                   | %{
                                                       optional(:agent) =>
                                                         ExOpenAI.Components.BetaAgentTag.t(),
                                                       required(:command_index) => integer(),
                                                       required(:delta) =>
                                                         ExOpenAI.Components.BetaShellCallOutputDelta.t(),
                                                       required(:item_id) => String.t(),
                                                       required(:output_index) => integer(),
                                                       required(:sequence_number) => integer(),
                                                       optional(:stream_id) => String.t(),
                                                       required(:type) =>
                                                         :"response.shell_call_output_content.delta"
                                                     })
                                                  | %{
                                                      optional(:agent) =>
                                                        ExOpenAI.Components.BetaAgentTag.t(),
                                                      required(:command_index) => integer(),
                                                      required(:item_id) => String.t(),
                                                      required(:output) =>
                                                        list(
                                                          ExOpenAI.Components.BetaFunctionShellCallOutputContent.t()
                                                        ),
                                                      required(:output_index) => integer(),
                                                      required(:sequence_number) => integer(),
                                                      optional(:stream_id) => String.t(),
                                                      required(:type) =>
                                                        :"response.shell_call_output_content.done"
                                                    })
                                                 | %{
                                                     optional(:agent) =>
                                                       ExOpenAI.Components.BetaAgentTag.t() | nil,
                                                     required(:response) =>
                                                       ExOpenAI.Components.BetaResponse.t(),
                                                     required(:sequence_number) => integer(),
                                                     optional(:stream_id) => String.t(),
                                                     required(:type) => :"response.in_progress"
                                                   })
                                                | %{
                                                    optional(:agent) =>
                                                      ExOpenAI.Components.BetaAgentTag.t() | nil,
                                                    required(:response) =>
                                                      ExOpenAI.Components.BetaResponse.t(),
                                                    required(:sequence_number) => integer(),
                                                    optional(:stream_id) => String.t(),
                                                    required(:type) => :"response.failed"
                                                  })
                                               | %{
                                                   optional(:agent) =>
                                                     ExOpenAI.Components.BetaAgentTag.t() | nil,
                                                   required(:response) =>
                                                     ExOpenAI.Components.BetaResponse.t(),
                                                   required(:sequence_number) => integer(),
                                                   optional(:stream_id) => String.t(),
                                                   required(:type) => :"response.incomplete"
                                                 })
                                              | %{
                                                  optional(:agent) =>
                                                    ExOpenAI.Components.BetaAgentTag.t() | nil,
                                                  required(:item) =>
                                                    ExOpenAI.Components.BetaOutputItem.t(),
                                                  required(:output_index) => integer(),
                                                  required(:sequence_number) => integer(),
                                                  optional(:stream_id) => String.t(),
                                                  required(:type) => :"response.output_item.added"
                                                })
                                             | %{
                                                 optional(:agent) =>
                                                   ExOpenAI.Components.BetaAgentTag.t() | nil,
                                                 required(:item) =>
                                                   ExOpenAI.Components.BetaOutputItem.t(),
                                                 required(:output_index) => integer(),
                                                 required(:sequence_number) => integer(),
                                                 optional(:stream_id) => String.t(),
                                                 required(:type) => :"response.output_item.done"
                                               })
                                            | %{
                                                optional(:agent) =>
                                                  ExOpenAI.Components.BetaAgentTag.t() | nil,
                                                required(:item_id) => String.t(),
                                                required(:output_index) => integer(),
                                                required(:part) => %{
                                                  required(:text) => String.t(),
                                                  required(:type) => :summary_text
                                                },
                                                required(:sequence_number) => integer(),
                                                optional(:stream_id) => String.t(),
                                                required(:summary_index) => integer(),
                                                required(:type) =>
                                                  :"response.reasoning_summary_part.added"
                                              })
                                           | %{
                                               optional(:agent) =>
                                                 ExOpenAI.Components.BetaAgentTag.t() | nil,
                                               required(:item_id) => String.t(),
                                               required(:output_index) => integer(),
                                               required(:part) => %{
                                                 required(:text) => String.t(),
                                                 required(:type) => :summary_text
                                               },
                                               required(:sequence_number) => integer(),
                                               optional(:status) => :incomplete,
                                               optional(:stream_id) => String.t(),
                                               required(:summary_index) => integer(),
                                               required(:type) =>
                                                 :"response.reasoning_summary_part.done"
                                             })
                                          | %{
                                              optional(:agent) =>
                                                ExOpenAI.Components.BetaAgentTag.t() | nil,
                                              required(:delta) => String.t(),
                                              required(:item_id) => String.t(),
                                              required(:output_index) => integer(),
                                              required(:sequence_number) => integer(),
                                              optional(:stream_id) => String.t(),
                                              required(:summary_index) => integer(),
                                              required(:type) =>
                                                :"response.reasoning_summary_text.delta"
                                            })
                                         | %{
                                             optional(:agent) =>
                                               ExOpenAI.Components.BetaAgentTag.t() | nil,
                                             required(:item_id) => String.t(),
                                             required(:output_index) => integer(),
                                             required(:sequence_number) => integer(),
                                             optional(:stream_id) => String.t(),
                                             required(:summary_index) => integer(),
                                             required(:text) => String.t(),
                                             required(:type) =>
                                               :"response.reasoning_summary_text.done"
                                           })
                                        | %{
                                            optional(:agent) =>
                                              ExOpenAI.Components.BetaAgentTag.t() | nil,
                                            required(:content_index) => integer(),
                                            required(:delta) => String.t(),
                                            required(:item_id) => String.t(),
                                            required(:output_index) => integer(),
                                            required(:sequence_number) => integer(),
                                            optional(:stream_id) => String.t(),
                                            required(:type) => :"response.reasoning_text.delta"
                                          })
                                       | %{
                                           optional(:agent) =>
                                             ExOpenAI.Components.BetaAgentTag.t() | nil,
                                           required(:content_index) => integer(),
                                           required(:item_id) => String.t(),
                                           required(:output_index) => integer(),
                                           required(:sequence_number) => integer(),
                                           optional(:stream_id) => String.t(),
                                           required(:text) => String.t(),
                                           required(:type) => :"response.reasoning_text.done"
                                         })
                                      | %{
                                          optional(:agent) =>
                                            ExOpenAI.Components.BetaAgentTag.t() | nil,
                                          required(:content_index) => integer(),
                                          required(:delta) => String.t(),
                                          required(:item_id) => String.t(),
                                          required(:output_index) => integer(),
                                          required(:sequence_number) => integer(),
                                          optional(:stream_id) => String.t(),
                                          required(:type) => :"response.refusal.delta"
                                        })
                                     | %{
                                         optional(:agent) =>
                                           ExOpenAI.Components.BetaAgentTag.t() | nil,
                                         required(:content_index) => integer(),
                                         required(:item_id) => String.t(),
                                         required(:output_index) => integer(),
                                         required(:refusal) => String.t(),
                                         required(:sequence_number) => integer(),
                                         optional(:stream_id) => String.t(),
                                         required(:type) => :"response.refusal.done"
                                       })
                                    | %{
                                        optional(:agent) =>
                                          ExOpenAI.Components.BetaAgentTag.t() | nil,
                                        required(:content_index) => integer(),
                                        required(:delta) => String.t(),
                                        required(:item_id) => String.t(),
                                        required(:logprobs) =>
                                          list(ExOpenAI.Components.BetaResponseLogProb.t()),
                                        required(:output_index) => integer(),
                                        required(:sequence_number) => integer(),
                                        optional(:stream_id) => String.t(),
                                        required(:type) => :"response.output_text.delta"
                                      })
                                   | %{
                                       optional(:agent) =>
                                         ExOpenAI.Components.BetaAgentTag.t() | nil,
                                       required(:content_index) => integer(),
                                       required(:item_id) => String.t(),
                                       required(:logprobs) =>
                                         list(ExOpenAI.Components.BetaResponseLogProb.t()),
                                       required(:output_index) => integer(),
                                       required(:sequence_number) => integer(),
                                       optional(:stream_id) => String.t(),
                                       required(:text) => String.t(),
                                       required(:type) => :"response.output_text.done"
                                     })
                                  | %{
                                      optional(:agent) =>
                                        ExOpenAI.Components.BetaAgentTag.t() | nil,
                                      required(:item_id) => String.t(),
                                      required(:output_index) => integer(),
                                      required(:sequence_number) => integer(),
                                      optional(:stream_id) => String.t(),
                                      required(:type) => :"response.web_search_call.completed"
                                    })
                                 | %{
                                     optional(:agent) =>
                                       ExOpenAI.Components.BetaAgentTag.t() | nil,
                                     required(:item_id) => String.t(),
                                     required(:output_index) => integer(),
                                     required(:sequence_number) => integer(),
                                     optional(:stream_id) => String.t(),
                                     required(:type) => :"response.web_search_call.in_progress"
                                   })
                                | %{
                                    optional(:agent) =>
                                      ExOpenAI.Components.BetaAgentTag.t() | nil,
                                    required(:item_id) => String.t(),
                                    required(:output_index) => integer(),
                                    required(:sequence_number) => integer(),
                                    optional(:stream_id) => String.t(),
                                    required(:type) => :"response.web_search_call.searching"
                                  })
                               | %{
                                   optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                                   required(:item_id) => String.t(),
                                   required(:output_index) => integer(),
                                   required(:sequence_number) => integer(),
                                   optional(:stream_id) => String.t(),
                                   required(:type) => :"response.image_generation_call.completed"
                                 })
                              | %{
                                  optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                                  required(:item_id) => String.t(),
                                  required(:output_index) => integer(),
                                  required(:sequence_number) => integer(),
                                  optional(:stream_id) => String.t(),
                                  required(:type) => :"response.image_generation_call.generating"
                                })
                             | %{
                                 optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                                 required(:item_id) => String.t(),
                                 required(:output_index) => integer(),
                                 required(:sequence_number) => integer(),
                                 optional(:stream_id) => String.t(),
                                 required(:type) => :"response.image_generation_call.in_progress"
                               })
                            | %{
                                optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                                optional(:background) => String.t(),
                                required(:item_id) => String.t(),
                                optional(:output_format) => String.t(),
                                required(:output_index) => integer(),
                                required(:partial_image_b64) => String.t(),
                                required(:partial_image_index) => integer(),
                                optional(:quality) => String.t(),
                                required(:sequence_number) => integer(),
                                optional(:size) => String.t(),
                                optional(:stream_id) => String.t(),
                                required(:type) => :"response.image_generation_call.partial_image"
                              })
                           | %{
                               optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                               required(:delta) => String.t(),
                               required(:item_id) => String.t(),
                               required(:output_index) => integer(),
                               required(:sequence_number) => integer(),
                               optional(:stream_id) => String.t(),
                               required(:type) => :"response.mcp_call_arguments.delta"
                             })
                          | %{
                              optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                              required(:arguments) => String.t(),
                              required(:item_id) => String.t(),
                              required(:output_index) => integer(),
                              required(:sequence_number) => integer(),
                              optional(:stream_id) => String.t(),
                              required(:type) => :"response.mcp_call_arguments.done"
                            })
                         | %{
                             optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                             required(:item_id) => String.t(),
                             required(:output_index) => integer(),
                             required(:sequence_number) => integer(),
                             optional(:stream_id) => String.t(),
                             required(:type) => :"response.mcp_call.completed"
                           })
                        | %{
                            optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                            required(:item_id) => String.t(),
                            required(:output_index) => integer(),
                            required(:sequence_number) => integer(),
                            optional(:stream_id) => String.t(),
                            required(:type) => :"response.mcp_call.failed"
                          })
                       | %{
                           optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                           required(:item_id) => String.t(),
                           required(:output_index) => integer(),
                           required(:sequence_number) => integer(),
                           optional(:stream_id) => String.t(),
                           required(:type) => :"response.mcp_call.in_progress"
                         })
                      | %{
                          optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                          required(:item_id) => String.t(),
                          required(:output_index) => integer(),
                          required(:sequence_number) => integer(),
                          optional(:stream_id) => String.t(),
                          required(:type) => :"response.mcp_list_tools.completed"
                        })
                     | %{
                         optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                         required(:item_id) => String.t(),
                         required(:output_index) => integer(),
                         required(:sequence_number) => integer(),
                         optional(:stream_id) => String.t(),
                         required(:type) => :"response.mcp_list_tools.failed"
                       })
                    | %{
                        optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                        required(:item_id) => String.t(),
                        required(:output_index) => integer(),
                        required(:sequence_number) => integer(),
                        optional(:stream_id) => String.t(),
                        required(:type) => :"response.mcp_list_tools.in_progress"
                      })
                   | %{
                       optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                       required(:annotation) => ExOpenAI.Components.BetaAnnotation.t() | nil,
                       required(:annotation_index) => integer(),
                       required(:content_index) => integer(),
                       required(:item_id) => String.t(),
                       required(:output_index) => integer(),
                       required(:sequence_number) => integer(),
                       optional(:stream_id) => String.t(),
                       required(:type) => :"response.output_text.annotation.added"
                     })
                  | %{
                      optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                      required(:response) => ExOpenAI.Components.BetaResponse.t(),
                      required(:sequence_number) => integer(),
                      optional(:stream_id) => String.t(),
                      required(:type) => :"response.queued"
                    })
                 | %{
                     optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                     required(:delta) => String.t(),
                     required(:item_id) => String.t(),
                     required(:output_index) => integer(),
                     required(:sequence_number) => integer(),
                     optional(:stream_id) => String.t(),
                     required(:type) => :"response.custom_tool_call_input.delta"
                   })
                | %{
                    optional(:agent) => ExOpenAI.Components.BetaAgentTag.t() | nil,
                    required(:input) => String.t(),
                    required(:item_id) => String.t(),
                    required(:output_index) => integer(),
                    required(:sequence_number) => integer(),
                    optional(:stream_id) => String.t(),
                    required(:type) => :"response.custom_tool_call_input.done"
                  })
               | ExOpenAI.Components.BetaResponseWsError.t())
              | ExOpenAI.Components.BetaResponseSteerAcceptedEvent.t())
             | ExOpenAI.Components.BetaResponseSteerPendingEvent.t())
            | ExOpenAI.Components.BetaResponseSteerFailedEvent.t())
           | ExOpenAI.Components.BetaResponseInjectCreatedEvent.t())
          | ExOpenAI.Components.BetaResponseInjectFailedEvent.t()
  @type input() ::
          ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((%{
                                                                          optional(:agent) =>
                                                                            ExOpenAI.Components.BetaAgentTag.input()
                                                                            | nil,
                                                                          required(:delta) =>
                                                                            String.t(),
                                                                          required(
                                                                            :sequence_number
                                                                          ) => integer(),
                                                                          optional(:stream_id) =>
                                                                            String.t(),
                                                                          required(:type) =>
                                                                            :"response.audio.delta"
                                                                            | String.t()
                                                                        }
                                                                        | %{
                                                                            optional(:agent) =>
                                                                              ExOpenAI.Components.BetaAgentTag.input()
                                                                              | nil,
                                                                            required(
                                                                              :sequence_number
                                                                            ) => integer(),
                                                                            optional(:stream_id) =>
                                                                              String.t(),
                                                                            required(:type) =>
                                                                              :"response.audio.done"
                                                                              | String.t()
                                                                          })
                                                                       | %{
                                                                           optional(:agent) =>
                                                                             ExOpenAI.Components.BetaAgentTag.input()
                                                                             | nil,
                                                                           required(:delta) =>
                                                                             String.t(),
                                                                           required(
                                                                             :sequence_number
                                                                           ) => integer(),
                                                                           optional(:stream_id) =>
                                                                             String.t(),
                                                                           required(:type) =>
                                                                             :"response.audio.transcript.delta"
                                                                             | String.t()
                                                                         })
                                                                      | %{
                                                                          optional(:agent) =>
                                                                            ExOpenAI.Components.BetaAgentTag.input()
                                                                            | nil,
                                                                          required(
                                                                            :sequence_number
                                                                          ) => integer(),
                                                                          optional(:stream_id) =>
                                                                            String.t(),
                                                                          required(:type) =>
                                                                            :"response.audio.transcript.done"
                                                                            | String.t()
                                                                        })
                                                                     | %{
                                                                         optional(:agent) =>
                                                                           ExOpenAI.Components.BetaAgentTag.input()
                                                                           | nil,
                                                                         required(:delta) =>
                                                                           String.t(),
                                                                         required(:item_id) =>
                                                                           String.t(),
                                                                         required(:output_index) =>
                                                                           integer(),
                                                                         required(
                                                                           :sequence_number
                                                                         ) => integer(),
                                                                         optional(:stream_id) =>
                                                                           String.t(),
                                                                         required(:type) =>
                                                                           :"response.code_interpreter_call_code.delta"
                                                                           | String.t()
                                                                       })
                                                                    | %{
                                                                        optional(:agent) =>
                                                                          ExOpenAI.Components.BetaAgentTag.input()
                                                                          | nil,
                                                                        required(:code) =>
                                                                          String.t(),
                                                                        required(:item_id) =>
                                                                          String.t(),
                                                                        required(:output_index) =>
                                                                          integer(),
                                                                        required(:sequence_number) =>
                                                                          integer(),
                                                                        optional(:stream_id) =>
                                                                          String.t(),
                                                                        required(:type) =>
                                                                          :"response.code_interpreter_call_code.done"
                                                                          | String.t()
                                                                      })
                                                                   | %{
                                                                       optional(:agent) =>
                                                                         ExOpenAI.Components.BetaAgentTag.input()
                                                                         | nil,
                                                                       required(:item_id) =>
                                                                         String.t(),
                                                                       required(:output_index) =>
                                                                         integer(),
                                                                       required(:sequence_number) =>
                                                                         integer(),
                                                                       optional(:stream_id) =>
                                                                         String.t(),
                                                                       required(:type) =>
                                                                         :"response.code_interpreter_call.completed"
                                                                         | String.t()
                                                                     })
                                                                  | %{
                                                                      optional(:agent) =>
                                                                        ExOpenAI.Components.BetaAgentTag.input()
                                                                        | nil,
                                                                      required(:item_id) =>
                                                                        String.t(),
                                                                      required(:output_index) =>
                                                                        integer(),
                                                                      required(:sequence_number) =>
                                                                        integer(),
                                                                      optional(:stream_id) =>
                                                                        String.t(),
                                                                      required(:type) =>
                                                                        :"response.code_interpreter_call.in_progress"
                                                                        | String.t()
                                                                    })
                                                                 | %{
                                                                     optional(:agent) =>
                                                                       ExOpenAI.Components.BetaAgentTag.input()
                                                                       | nil,
                                                                     required(:item_id) =>
                                                                       String.t(),
                                                                     required(:output_index) =>
                                                                       integer(),
                                                                     required(:sequence_number) =>
                                                                       integer(),
                                                                     optional(:stream_id) =>
                                                                       String.t(),
                                                                     required(:type) =>
                                                                       :"response.code_interpreter_call.interpreting"
                                                                       | String.t()
                                                                   })
                                                                | %{
                                                                    optional(:agent) =>
                                                                      ExOpenAI.Components.BetaAgentTag.input(),
                                                                    required(:item_id) =>
                                                                      String.t(),
                                                                    required(:output_index) =>
                                                                      integer(),
                                                                    required(:sequence_number) =>
                                                                      integer(),
                                                                    optional(:stream_id) =>
                                                                      String.t(),
                                                                    required(:type) =>
                                                                      :"response.compaction.compacting"
                                                                      | String.t()
                                                                  })
                                                               | %{
                                                                   optional(:agent) =>
                                                                     ExOpenAI.Components.BetaAgentTag.input()
                                                                     | nil,
                                                                   required(:response) =>
                                                                     ExOpenAI.Components.BetaResponse.input(),
                                                                   required(:sequence_number) =>
                                                                     integer(),
                                                                   optional(:stream_id) =>
                                                                     String.t(),
                                                                   required(:type) =>
                                                                     :"response.completed"
                                                                     | String.t()
                                                                 })
                                                              | %{
                                                                  optional(:agent) =>
                                                                    ExOpenAI.Components.BetaAgentTag.input()
                                                                    | nil,
                                                                  required(:content_index) =>
                                                                    integer(),
                                                                  required(:item_id) =>
                                                                    String.t(),
                                                                  required(:output_index) =>
                                                                    integer(),
                                                                  required(:part) =>
                                                                    ExOpenAI.Components.BetaOutputContent.input(),
                                                                  required(:sequence_number) =>
                                                                    integer(),
                                                                  optional(:stream_id) =>
                                                                    String.t(),
                                                                  required(:type) =>
                                                                    :"response.content_part.added"
                                                                    | String.t()
                                                                })
                                                             | %{
                                                                 optional(:agent) =>
                                                                   ExOpenAI.Components.BetaAgentTag.input()
                                                                   | nil,
                                                                 required(:content_index) =>
                                                                   integer(),
                                                                 required(:item_id) => String.t(),
                                                                 required(:output_index) =>
                                                                   integer(),
                                                                 required(:part) =>
                                                                   ExOpenAI.Components.BetaOutputContent.input(),
                                                                 required(:sequence_number) =>
                                                                   integer(),
                                                                 optional(:stream_id) =>
                                                                   String.t(),
                                                                 required(:type) =>
                                                                   :"response.content_part.done"
                                                                   | String.t()
                                                               })
                                                            | %{
                                                                optional(:agent) =>
                                                                  ExOpenAI.Components.BetaAgentTag.input()
                                                                  | nil,
                                                                required(:response) =>
                                                                  ExOpenAI.Components.BetaResponse.input(),
                                                                required(:sequence_number) =>
                                                                  integer(),
                                                                optional(:stream_id) =>
                                                                  String.t(),
                                                                required(:type) =>
                                                                  :"response.created" | String.t()
                                                              })
                                                           | %{
                                                               optional(:agent) =>
                                                                 ExOpenAI.Components.BetaAgentTag.input()
                                                                 | nil,
                                                               required(:item_id) => String.t(),
                                                               required(:output_index) =>
                                                                 integer(),
                                                               required(:sequence_number) =>
                                                                 integer(),
                                                               optional(:stream_id) => String.t(),
                                                               required(:type) =>
                                                                 :"response.file_search_call.completed"
                                                                 | String.t()
                                                             })
                                                          | %{
                                                              optional(:agent) =>
                                                                ExOpenAI.Components.BetaAgentTag.input()
                                                                | nil,
                                                              required(:item_id) => String.t(),
                                                              required(:output_index) =>
                                                                integer(),
                                                              required(:sequence_number) =>
                                                                integer(),
                                                              optional(:stream_id) => String.t(),
                                                              required(:type) =>
                                                                :"response.file_search_call.in_progress"
                                                                | String.t()
                                                            })
                                                         | %{
                                                             optional(:agent) =>
                                                               ExOpenAI.Components.BetaAgentTag.input()
                                                               | nil,
                                                             required(:item_id) => String.t(),
                                                             required(:output_index) => integer(),
                                                             required(:sequence_number) =>
                                                               integer(),
                                                             optional(:stream_id) => String.t(),
                                                             required(:type) =>
                                                               :"response.file_search_call.searching"
                                                               | String.t()
                                                           })
                                                        | %{
                                                            optional(:agent) =>
                                                              ExOpenAI.Components.BetaAgentTag.input()
                                                              | nil,
                                                            required(:delta) => String.t(),
                                                            required(:item_id) => String.t(),
                                                            required(:output_index) => integer(),
                                                            required(:sequence_number) =>
                                                              integer(),
                                                            optional(:stream_id) => String.t(),
                                                            required(:type) =>
                                                              :"response.function_call_arguments.delta"
                                                              | String.t()
                                                          })
                                                       | %{
                                                           optional(:agent) =>
                                                             ExOpenAI.Components.BetaAgentTag.input()
                                                             | nil,
                                                           required(:arguments) => String.t(),
                                                           required(:item_id) => String.t(),
                                                           required(:output_index) => integer(),
                                                           required(:sequence_number) =>
                                                             integer(),
                                                           optional(:stream_id) => String.t(),
                                                           required(:type) =>
                                                             :"response.function_call_arguments.done"
                                                             | String.t()
                                                         })
                                                      | %{
                                                          optional(:agent) =>
                                                            ExOpenAI.Components.BetaAgentTag.input(),
                                                          required(:command) => String.t(),
                                                          required(:command_index) => integer(),
                                                          required(:output_index) => integer(),
                                                          required(:sequence_number) => integer(),
                                                          optional(:stream_id) => String.t(),
                                                          required(:type) =>
                                                            :"response.shell_call_command.added"
                                                            | String.t()
                                                        })
                                                     | %{
                                                         optional(:agent) =>
                                                           ExOpenAI.Components.BetaAgentTag.input(),
                                                         required(:command_index) => integer(),
                                                         required(:delta) => String.t(),
                                                         optional(:obfuscation) => String.t(),
                                                         required(:output_index) => integer(),
                                                         required(:sequence_number) => integer(),
                                                         optional(:stream_id) => String.t(),
                                                         required(:type) =>
                                                           :"response.shell_call_command.delta"
                                                           | String.t()
                                                       })
                                                    | %{
                                                        optional(:agent) =>
                                                          ExOpenAI.Components.BetaAgentTag.input(),
                                                        required(:command) => String.t(),
                                                        required(:command_index) => integer(),
                                                        required(:output_index) => integer(),
                                                        required(:sequence_number) => integer(),
                                                        optional(:stream_id) => String.t(),
                                                        required(:type) =>
                                                          :"response.shell_call_command.done"
                                                          | String.t()
                                                      })
                                                   | %{
                                                       optional(:agent) =>
                                                         ExOpenAI.Components.BetaAgentTag.input(),
                                                       required(:command_index) => integer(),
                                                       required(:delta) =>
                                                         ExOpenAI.Components.BetaShellCallOutputDelta.input(),
                                                       required(:item_id) => String.t(),
                                                       required(:output_index) => integer(),
                                                       required(:sequence_number) => integer(),
                                                       optional(:stream_id) => String.t(),
                                                       required(:type) =>
                                                         :"response.shell_call_output_content.delta"
                                                         | String.t()
                                                     })
                                                  | %{
                                                      optional(:agent) =>
                                                        ExOpenAI.Components.BetaAgentTag.input(),
                                                      required(:command_index) => integer(),
                                                      required(:item_id) => String.t(),
                                                      required(:output) =>
                                                        list(
                                                          ExOpenAI.Components.BetaFunctionShellCallOutputContent.input()
                                                        ),
                                                      required(:output_index) => integer(),
                                                      required(:sequence_number) => integer(),
                                                      optional(:stream_id) => String.t(),
                                                      required(:type) =>
                                                        :"response.shell_call_output_content.done"
                                                        | String.t()
                                                    })
                                                 | %{
                                                     optional(:agent) =>
                                                       ExOpenAI.Components.BetaAgentTag.input()
                                                       | nil,
                                                     required(:response) =>
                                                       ExOpenAI.Components.BetaResponse.input(),
                                                     required(:sequence_number) => integer(),
                                                     optional(:stream_id) => String.t(),
                                                     required(:type) =>
                                                       :"response.in_progress" | String.t()
                                                   })
                                                | %{
                                                    optional(:agent) =>
                                                      ExOpenAI.Components.BetaAgentTag.input()
                                                      | nil,
                                                    required(:response) =>
                                                      ExOpenAI.Components.BetaResponse.input(),
                                                    required(:sequence_number) => integer(),
                                                    optional(:stream_id) => String.t(),
                                                    required(:type) =>
                                                      :"response.failed" | String.t()
                                                  })
                                               | %{
                                                   optional(:agent) =>
                                                     ExOpenAI.Components.BetaAgentTag.input()
                                                     | nil,
                                                   required(:response) =>
                                                     ExOpenAI.Components.BetaResponse.input(),
                                                   required(:sequence_number) => integer(),
                                                   optional(:stream_id) => String.t(),
                                                   required(:type) =>
                                                     :"response.incomplete" | String.t()
                                                 })
                                              | %{
                                                  optional(:agent) =>
                                                    ExOpenAI.Components.BetaAgentTag.input() | nil,
                                                  required(:item) =>
                                                    ExOpenAI.Components.BetaOutputItem.input(),
                                                  required(:output_index) => integer(),
                                                  required(:sequence_number) => integer(),
                                                  optional(:stream_id) => String.t(),
                                                  required(:type) =>
                                                    :"response.output_item.added" | String.t()
                                                })
                                             | %{
                                                 optional(:agent) =>
                                                   ExOpenAI.Components.BetaAgentTag.input() | nil,
                                                 required(:item) =>
                                                   ExOpenAI.Components.BetaOutputItem.input(),
                                                 required(:output_index) => integer(),
                                                 required(:sequence_number) => integer(),
                                                 optional(:stream_id) => String.t(),
                                                 required(:type) =>
                                                   :"response.output_item.done" | String.t()
                                               })
                                            | %{
                                                optional(:agent) =>
                                                  ExOpenAI.Components.BetaAgentTag.input() | nil,
                                                required(:item_id) => String.t(),
                                                required(:output_index) => integer(),
                                                required(:part) => %{
                                                  required(:text) => String.t(),
                                                  required(:type) => :summary_text | String.t()
                                                },
                                                required(:sequence_number) => integer(),
                                                optional(:stream_id) => String.t(),
                                                required(:summary_index) => integer(),
                                                required(:type) =>
                                                  :"response.reasoning_summary_part.added"
                                                  | String.t()
                                              })
                                           | %{
                                               optional(:agent) =>
                                                 ExOpenAI.Components.BetaAgentTag.input() | nil,
                                               required(:item_id) => String.t(),
                                               required(:output_index) => integer(),
                                               required(:part) => %{
                                                 required(:text) => String.t(),
                                                 required(:type) => :summary_text | String.t()
                                               },
                                               required(:sequence_number) => integer(),
                                               optional(:status) => :incomplete | String.t(),
                                               optional(:stream_id) => String.t(),
                                               required(:summary_index) => integer(),
                                               required(:type) =>
                                                 :"response.reasoning_summary_part.done"
                                                 | String.t()
                                             })
                                          | %{
                                              optional(:agent) =>
                                                ExOpenAI.Components.BetaAgentTag.input() | nil,
                                              required(:delta) => String.t(),
                                              required(:item_id) => String.t(),
                                              required(:output_index) => integer(),
                                              required(:sequence_number) => integer(),
                                              optional(:stream_id) => String.t(),
                                              required(:summary_index) => integer(),
                                              required(:type) =>
                                                :"response.reasoning_summary_text.delta"
                                                | String.t()
                                            })
                                         | %{
                                             optional(:agent) =>
                                               ExOpenAI.Components.BetaAgentTag.input() | nil,
                                             required(:item_id) => String.t(),
                                             required(:output_index) => integer(),
                                             required(:sequence_number) => integer(),
                                             optional(:stream_id) => String.t(),
                                             required(:summary_index) => integer(),
                                             required(:text) => String.t(),
                                             required(:type) =>
                                               :"response.reasoning_summary_text.done"
                                               | String.t()
                                           })
                                        | %{
                                            optional(:agent) =>
                                              ExOpenAI.Components.BetaAgentTag.input() | nil,
                                            required(:content_index) => integer(),
                                            required(:delta) => String.t(),
                                            required(:item_id) => String.t(),
                                            required(:output_index) => integer(),
                                            required(:sequence_number) => integer(),
                                            optional(:stream_id) => String.t(),
                                            required(:type) =>
                                              :"response.reasoning_text.delta" | String.t()
                                          })
                                       | %{
                                           optional(:agent) =>
                                             ExOpenAI.Components.BetaAgentTag.input() | nil,
                                           required(:content_index) => integer(),
                                           required(:item_id) => String.t(),
                                           required(:output_index) => integer(),
                                           required(:sequence_number) => integer(),
                                           optional(:stream_id) => String.t(),
                                           required(:text) => String.t(),
                                           required(:type) =>
                                             :"response.reasoning_text.done" | String.t()
                                         })
                                      | %{
                                          optional(:agent) =>
                                            ExOpenAI.Components.BetaAgentTag.input() | nil,
                                          required(:content_index) => integer(),
                                          required(:delta) => String.t(),
                                          required(:item_id) => String.t(),
                                          required(:output_index) => integer(),
                                          required(:sequence_number) => integer(),
                                          optional(:stream_id) => String.t(),
                                          required(:type) =>
                                            :"response.refusal.delta" | String.t()
                                        })
                                     | %{
                                         optional(:agent) =>
                                           ExOpenAI.Components.BetaAgentTag.input() | nil,
                                         required(:content_index) => integer(),
                                         required(:item_id) => String.t(),
                                         required(:output_index) => integer(),
                                         required(:refusal) => String.t(),
                                         required(:sequence_number) => integer(),
                                         optional(:stream_id) => String.t(),
                                         required(:type) => :"response.refusal.done" | String.t()
                                       })
                                    | %{
                                        optional(:agent) =>
                                          ExOpenAI.Components.BetaAgentTag.input() | nil,
                                        required(:content_index) => integer(),
                                        required(:delta) => String.t(),
                                        required(:item_id) => String.t(),
                                        required(:logprobs) =>
                                          list(ExOpenAI.Components.BetaResponseLogProb.input()),
                                        required(:output_index) => integer(),
                                        required(:sequence_number) => integer(),
                                        optional(:stream_id) => String.t(),
                                        required(:type) =>
                                          :"response.output_text.delta" | String.t()
                                      })
                                   | %{
                                       optional(:agent) =>
                                         ExOpenAI.Components.BetaAgentTag.input() | nil,
                                       required(:content_index) => integer(),
                                       required(:item_id) => String.t(),
                                       required(:logprobs) =>
                                         list(ExOpenAI.Components.BetaResponseLogProb.input()),
                                       required(:output_index) => integer(),
                                       required(:sequence_number) => integer(),
                                       optional(:stream_id) => String.t(),
                                       required(:text) => String.t(),
                                       required(:type) =>
                                         :"response.output_text.done" | String.t()
                                     })
                                  | %{
                                      optional(:agent) =>
                                        ExOpenAI.Components.BetaAgentTag.input() | nil,
                                      required(:item_id) => String.t(),
                                      required(:output_index) => integer(),
                                      required(:sequence_number) => integer(),
                                      optional(:stream_id) => String.t(),
                                      required(:type) =>
                                        :"response.web_search_call.completed" | String.t()
                                    })
                                 | %{
                                     optional(:agent) =>
                                       ExOpenAI.Components.BetaAgentTag.input() | nil,
                                     required(:item_id) => String.t(),
                                     required(:output_index) => integer(),
                                     required(:sequence_number) => integer(),
                                     optional(:stream_id) => String.t(),
                                     required(:type) =>
                                       :"response.web_search_call.in_progress" | String.t()
                                   })
                                | %{
                                    optional(:agent) =>
                                      ExOpenAI.Components.BetaAgentTag.input() | nil,
                                    required(:item_id) => String.t(),
                                    required(:output_index) => integer(),
                                    required(:sequence_number) => integer(),
                                    optional(:stream_id) => String.t(),
                                    required(:type) =>
                                      :"response.web_search_call.searching" | String.t()
                                  })
                               | %{
                                   optional(:agent) =>
                                     ExOpenAI.Components.BetaAgentTag.input() | nil,
                                   required(:item_id) => String.t(),
                                   required(:output_index) => integer(),
                                   required(:sequence_number) => integer(),
                                   optional(:stream_id) => String.t(),
                                   required(:type) =>
                                     :"response.image_generation_call.completed" | String.t()
                                 })
                              | %{
                                  optional(:agent) =>
                                    ExOpenAI.Components.BetaAgentTag.input() | nil,
                                  required(:item_id) => String.t(),
                                  required(:output_index) => integer(),
                                  required(:sequence_number) => integer(),
                                  optional(:stream_id) => String.t(),
                                  required(:type) =>
                                    :"response.image_generation_call.generating" | String.t()
                                })
                             | %{
                                 optional(:agent) =>
                                   ExOpenAI.Components.BetaAgentTag.input() | nil,
                                 required(:item_id) => String.t(),
                                 required(:output_index) => integer(),
                                 required(:sequence_number) => integer(),
                                 optional(:stream_id) => String.t(),
                                 required(:type) =>
                                   :"response.image_generation_call.in_progress" | String.t()
                               })
                            | %{
                                optional(:agent) =>
                                  ExOpenAI.Components.BetaAgentTag.input() | nil,
                                optional(:background) => String.t(),
                                required(:item_id) => String.t(),
                                optional(:output_format) => String.t(),
                                required(:output_index) => integer(),
                                required(:partial_image_b64) => String.t(),
                                required(:partial_image_index) => integer(),
                                optional(:quality) => String.t(),
                                required(:sequence_number) => integer(),
                                optional(:size) => String.t(),
                                optional(:stream_id) => String.t(),
                                required(:type) =>
                                  :"response.image_generation_call.partial_image" | String.t()
                              })
                           | %{
                               optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                               required(:delta) => String.t(),
                               required(:item_id) => String.t(),
                               required(:output_index) => integer(),
                               required(:sequence_number) => integer(),
                               optional(:stream_id) => String.t(),
                               required(:type) =>
                                 :"response.mcp_call_arguments.delta" | String.t()
                             })
                          | %{
                              optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                              required(:arguments) => String.t(),
                              required(:item_id) => String.t(),
                              required(:output_index) => integer(),
                              required(:sequence_number) => integer(),
                              optional(:stream_id) => String.t(),
                              required(:type) => :"response.mcp_call_arguments.done" | String.t()
                            })
                         | %{
                             optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                             required(:item_id) => String.t(),
                             required(:output_index) => integer(),
                             required(:sequence_number) => integer(),
                             optional(:stream_id) => String.t(),
                             required(:type) => :"response.mcp_call.completed" | String.t()
                           })
                        | %{
                            optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                            required(:item_id) => String.t(),
                            required(:output_index) => integer(),
                            required(:sequence_number) => integer(),
                            optional(:stream_id) => String.t(),
                            required(:type) => :"response.mcp_call.failed" | String.t()
                          })
                       | %{
                           optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                           required(:item_id) => String.t(),
                           required(:output_index) => integer(),
                           required(:sequence_number) => integer(),
                           optional(:stream_id) => String.t(),
                           required(:type) => :"response.mcp_call.in_progress" | String.t()
                         })
                      | %{
                          optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                          required(:item_id) => String.t(),
                          required(:output_index) => integer(),
                          required(:sequence_number) => integer(),
                          optional(:stream_id) => String.t(),
                          required(:type) => :"response.mcp_list_tools.completed" | String.t()
                        })
                     | %{
                         optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                         required(:item_id) => String.t(),
                         required(:output_index) => integer(),
                         required(:sequence_number) => integer(),
                         optional(:stream_id) => String.t(),
                         required(:type) => :"response.mcp_list_tools.failed" | String.t()
                       })
                    | %{
                        optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                        required(:item_id) => String.t(),
                        required(:output_index) => integer(),
                        required(:sequence_number) => integer(),
                        optional(:stream_id) => String.t(),
                        required(:type) => :"response.mcp_list_tools.in_progress" | String.t()
                      })
                   | %{
                       optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                       required(:annotation) => ExOpenAI.Components.BetaAnnotation.input() | nil,
                       required(:annotation_index) => integer(),
                       required(:content_index) => integer(),
                       required(:item_id) => String.t(),
                       required(:output_index) => integer(),
                       required(:sequence_number) => integer(),
                       optional(:stream_id) => String.t(),
                       required(:type) => :"response.output_text.annotation.added" | String.t()
                     })
                  | %{
                      optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                      required(:response) => ExOpenAI.Components.BetaResponse.input(),
                      required(:sequence_number) => integer(),
                      optional(:stream_id) => String.t(),
                      required(:type) => :"response.queued" | String.t()
                    })
                 | %{
                     optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                     required(:delta) => String.t(),
                     required(:item_id) => String.t(),
                     required(:output_index) => integer(),
                     required(:sequence_number) => integer(),
                     optional(:stream_id) => String.t(),
                     required(:type) => :"response.custom_tool_call_input.delta" | String.t()
                   })
                | %{
                    optional(:agent) => ExOpenAI.Components.BetaAgentTag.input() | nil,
                    required(:input) => String.t(),
                    required(:item_id) => String.t(),
                    required(:output_index) => integer(),
                    required(:sequence_number) => integer(),
                    optional(:stream_id) => String.t(),
                    required(:type) => :"response.custom_tool_call_input.done" | String.t()
                  })
               | ExOpenAI.Components.BetaResponseWsError.input())
              | ExOpenAI.Components.BetaResponseSteerAcceptedEvent.input())
             | ExOpenAI.Components.BetaResponseSteerPendingEvent.input())
            | ExOpenAI.Components.BetaResponseSteerFailedEvent.input())
           | ExOpenAI.Components.BetaResponseInjectCreatedEvent.input())
          | ExOpenAI.Components.BetaResponseInjectFailedEvent.input()
end
