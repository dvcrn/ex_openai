defmodule ExOpenAI.Components.ResponsesServerEvent do
  @moduledoc """
  Server events emitted by the Responses WebSocket server.


  ## Type

  `%{ required(:delta) => String.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.delta" } | %{ required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.done" } | %{ required(:delta) => String.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.transcript.delta" } | %{ required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.audio.transcript.done" } | %{ required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call_code.delta" } | %{ required(:code) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call_code.done" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call.completed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call.in_progress" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.code_interpreter_call.interpreting" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.compaction.compacting" } | %{ required(:response) => ExOpenAI.Components.Response.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.completed" } | %{ required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => ExOpenAI.Components.OutputContent.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.content_part.added" } | %{ required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => ExOpenAI.Components.OutputContent.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.content_part.done" } | %{ required(:response) => ExOpenAI.Components.Response.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.created" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.file_search_call.completed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.file_search_call.in_progress" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.file_search_call.searching" } | %{ required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.function_call_arguments.delta" } | %{ required(:arguments) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.function_call_arguments.done" } | %{ required(:command) => String.t(), required(:command_index) => integer(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_command.added" } | %{ required(:command_index) => integer(), required(:delta) => String.t(), optional(:obfuscation) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_command.delta" } | %{ required(:command) => String.t(), required(:command_index) => integer(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_command.done" } | %{ required(:command_index) => integer(), required(:delta) => ExOpenAI.Components.ShellCallOutputDelta.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_output_content.delta" } | %{ required(:command_index) => integer(), required(:item_id) => String.t(), required(:output) => list(ExOpenAI.Components.FunctionShellCallOutputContent.t()), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.shell_call_output_content.done" } | %{ required(:response) => ExOpenAI.Components.Response.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.in_progress" } | %{ required(:response) => ExOpenAI.Components.Response.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.failed" } | %{ required(:response) => ExOpenAI.Components.Response.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.incomplete" } | %{ required(:item) => ExOpenAI.Components.OutputItem.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_item.added" } | %{ required(:item) => ExOpenAI.Components.OutputItem.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_item.done" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => %{required(:text) => String.t(), required(:type) => :summary_text}, required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:type) => :"response.reasoning_summary_part.added" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:part) => %{required(:text) => String.t(), required(:type) => :summary_text}, required(:sequence_number) => integer(), optional(:status) => :incomplete, optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:type) => :"response.reasoning_summary_part.done" } | %{ required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:type) => :"response.reasoning_summary_text.delta" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:summary_index) => integer(), required(:text) => String.t(), required(:type) => :"response.reasoning_summary_text.done" } | %{ required(:content_index) => integer(), required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.reasoning_text.delta" } | %{ required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:text) => String.t(), required(:type) => :"response.reasoning_text.done" } | %{ required(:content_index) => integer(), required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.refusal.delta" } | %{ required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:refusal) => String.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.refusal.done" } | %{ required(:content_index) => integer(), required(:delta) => String.t(), required(:item_id) => String.t(), required(:logprobs) => list(ExOpenAI.Components.ResponseLogProb.t()), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_text.delta" } | %{ required(:content_index) => integer(), required(:item_id) => String.t(), required(:logprobs) => list(ExOpenAI.Components.ResponseLogProb.t()), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:text) => String.t(), required(:type) => :"response.output_text.done" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.web_search_call.completed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.web_search_call.in_progress" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.web_search_call.searching" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.completed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.generating" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.in_progress" } | %{ optional(:background) => String.t(), required(:item_id) => String.t(), optional(:output_format) => String.t(), required(:output_index) => integer(), required(:partial_image_b64) => String.t(), required(:partial_image_index) => integer(), optional(:quality) => String.t(), required(:sequence_number) => integer(), optional(:size) => String.t(), optional(:stream_id) => String.t(), required(:type) => :"response.image_generation_call.partial_image" } | %{ required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call_arguments.delta" } | %{ required(:arguments) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call_arguments.done" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call.completed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call.failed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_call.in_progress" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_list_tools.completed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_list_tools.failed" } | %{ required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.mcp_list_tools.in_progress" } | %{ required(:annotation) => ExOpenAI.Components.Annotation.t() | nil, required(:annotation_index) => integer(), required(:content_index) => integer(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.output_text.annotation.added" } | %{ required(:response) => ExOpenAI.Components.Response.t(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.queued" } | %{ required(:delta) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.custom_tool_call_input.delta" } | %{ required(:input) => String.t(), required(:item_id) => String.t(), required(:output_index) => integer(), required(:sequence_number) => integer(), optional(:stream_id) => String.t(), required(:type) => :"response.custom_tool_call_input.done" } | ExOpenAI.Components.ResponseWsError.t() | ExOpenAI.Components.ResponseSteerAcceptedEvent.t() | ExOpenAI.Components.ResponseSteerPendingEvent.t() | ExOpenAI.Components.ResponseSteerFailedEvent.t()`
  """
  @type t() ::
          ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((%{
                                                                        required(:delta) =>
                                                                          String.t(),
                                                                        required(:sequence_number) =>
                                                                          integer(),
                                                                        optional(:stream_id) =>
                                                                          String.t(),
                                                                        required(:type) =>
                                                                          :"response.audio.delta"
                                                                      }
                                                                      | %{
                                                                          required(
                                                                            :sequence_number
                                                                          ) => integer(),
                                                                          optional(:stream_id) =>
                                                                            String.t(),
                                                                          required(:type) =>
                                                                            :"response.audio.done"
                                                                        })
                                                                     | %{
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
                                                                        required(:sequence_number) =>
                                                                          integer(),
                                                                        optional(:stream_id) =>
                                                                          String.t(),
                                                                        required(:type) =>
                                                                          :"response.audio.transcript.done"
                                                                      })
                                                                   | %{
                                                                       required(:delta) =>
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
                                                                         :"response.code_interpreter_call_code.delta"
                                                                     })
                                                                  | %{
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
                                                                 required(:response) =>
                                                                   ExOpenAI.Components.Response.t(),
                                                                 required(:sequence_number) =>
                                                                   integer(),
                                                                 optional(:stream_id) =>
                                                                   String.t(),
                                                                 required(:type) =>
                                                                   :"response.completed"
                                                               })
                                                            | %{
                                                                required(:content_index) =>
                                                                  integer(),
                                                                required(:item_id) => String.t(),
                                                                required(:output_index) =>
                                                                  integer(),
                                                                required(:part) =>
                                                                  ExOpenAI.Components.OutputContent.t(),
                                                                required(:sequence_number) =>
                                                                  integer(),
                                                                optional(:stream_id) =>
                                                                  String.t(),
                                                                required(:type) =>
                                                                  :"response.content_part.added"
                                                              })
                                                           | %{
                                                               required(:content_index) =>
                                                                 integer(),
                                                               required(:item_id) => String.t(),
                                                               required(:output_index) =>
                                                                 integer(),
                                                               required(:part) =>
                                                                 ExOpenAI.Components.OutputContent.t(),
                                                               required(:sequence_number) =>
                                                                 integer(),
                                                               optional(:stream_id) => String.t(),
                                                               required(:type) =>
                                                                 :"response.content_part.done"
                                                             })
                                                          | %{
                                                              required(:response) =>
                                                                ExOpenAI.Components.Response.t(),
                                                              required(:sequence_number) =>
                                                                integer(),
                                                              optional(:stream_id) => String.t(),
                                                              required(:type) =>
                                                                :"response.created"
                                                            })
                                                         | %{
                                                             required(:item_id) => String.t(),
                                                             required(:output_index) => integer(),
                                                             required(:sequence_number) =>
                                                               integer(),
                                                             optional(:stream_id) => String.t(),
                                                             required(:type) =>
                                                               :"response.file_search_call.completed"
                                                           })
                                                        | %{
                                                            required(:item_id) => String.t(),
                                                            required(:output_index) => integer(),
                                                            required(:sequence_number) =>
                                                              integer(),
                                                            optional(:stream_id) => String.t(),
                                                            required(:type) =>
                                                              :"response.file_search_call.in_progress"
                                                          })
                                                       | %{
                                                           required(:item_id) => String.t(),
                                                           required(:output_index) => integer(),
                                                           required(:sequence_number) =>
                                                             integer(),
                                                           optional(:stream_id) => String.t(),
                                                           required(:type) =>
                                                             :"response.file_search_call.searching"
                                                         })
                                                      | %{
                                                          required(:delta) => String.t(),
                                                          required(:item_id) => String.t(),
                                                          required(:output_index) => integer(),
                                                          required(:sequence_number) => integer(),
                                                          optional(:stream_id) => String.t(),
                                                          required(:type) =>
                                                            :"response.function_call_arguments.delta"
                                                        })
                                                     | %{
                                                         required(:arguments) => String.t(),
                                                         required(:item_id) => String.t(),
                                                         required(:output_index) => integer(),
                                                         required(:sequence_number) => integer(),
                                                         optional(:stream_id) => String.t(),
                                                         required(:type) =>
                                                           :"response.function_call_arguments.done"
                                                       })
                                                    | %{
                                                        required(:command) => String.t(),
                                                        required(:command_index) => integer(),
                                                        required(:output_index) => integer(),
                                                        required(:sequence_number) => integer(),
                                                        optional(:stream_id) => String.t(),
                                                        required(:type) =>
                                                          :"response.shell_call_command.added"
                                                      })
                                                   | %{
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
                                                      required(:command) => String.t(),
                                                      required(:command_index) => integer(),
                                                      required(:output_index) => integer(),
                                                      required(:sequence_number) => integer(),
                                                      optional(:stream_id) => String.t(),
                                                      required(:type) =>
                                                        :"response.shell_call_command.done"
                                                    })
                                                 | %{
                                                     required(:command_index) => integer(),
                                                     required(:delta) =>
                                                       ExOpenAI.Components.ShellCallOutputDelta.t(),
                                                     required(:item_id) => String.t(),
                                                     required(:output_index) => integer(),
                                                     required(:sequence_number) => integer(),
                                                     optional(:stream_id) => String.t(),
                                                     required(:type) =>
                                                       :"response.shell_call_output_content.delta"
                                                   })
                                                | %{
                                                    required(:command_index) => integer(),
                                                    required(:item_id) => String.t(),
                                                    required(:output) =>
                                                      list(
                                                        ExOpenAI.Components.FunctionShellCallOutputContent.t()
                                                      ),
                                                    required(:output_index) => integer(),
                                                    required(:sequence_number) => integer(),
                                                    optional(:stream_id) => String.t(),
                                                    required(:type) =>
                                                      :"response.shell_call_output_content.done"
                                                  })
                                               | %{
                                                   required(:response) =>
                                                     ExOpenAI.Components.Response.t(),
                                                   required(:sequence_number) => integer(),
                                                   optional(:stream_id) => String.t(),
                                                   required(:type) => :"response.in_progress"
                                                 })
                                              | %{
                                                  required(:response) =>
                                                    ExOpenAI.Components.Response.t(),
                                                  required(:sequence_number) => integer(),
                                                  optional(:stream_id) => String.t(),
                                                  required(:type) => :"response.failed"
                                                })
                                             | %{
                                                 required(:response) =>
                                                   ExOpenAI.Components.Response.t(),
                                                 required(:sequence_number) => integer(),
                                                 optional(:stream_id) => String.t(),
                                                 required(:type) => :"response.incomplete"
                                               })
                                            | %{
                                                required(:item) =>
                                                  ExOpenAI.Components.OutputItem.t(),
                                                required(:output_index) => integer(),
                                                required(:sequence_number) => integer(),
                                                optional(:stream_id) => String.t(),
                                                required(:type) => :"response.output_item.added"
                                              })
                                           | %{
                                               required(:item) =>
                                                 ExOpenAI.Components.OutputItem.t(),
                                               required(:output_index) => integer(),
                                               required(:sequence_number) => integer(),
                                               optional(:stream_id) => String.t(),
                                               required(:type) => :"response.output_item.done"
                                             })
                                          | %{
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
                                          required(:content_index) => integer(),
                                          required(:delta) => String.t(),
                                          required(:item_id) => String.t(),
                                          required(:output_index) => integer(),
                                          required(:sequence_number) => integer(),
                                          optional(:stream_id) => String.t(),
                                          required(:type) => :"response.reasoning_text.delta"
                                        })
                                     | %{
                                         required(:content_index) => integer(),
                                         required(:item_id) => String.t(),
                                         required(:output_index) => integer(),
                                         required(:sequence_number) => integer(),
                                         optional(:stream_id) => String.t(),
                                         required(:text) => String.t(),
                                         required(:type) => :"response.reasoning_text.done"
                                       })
                                    | %{
                                        required(:content_index) => integer(),
                                        required(:delta) => String.t(),
                                        required(:item_id) => String.t(),
                                        required(:output_index) => integer(),
                                        required(:sequence_number) => integer(),
                                        optional(:stream_id) => String.t(),
                                        required(:type) => :"response.refusal.delta"
                                      })
                                   | %{
                                       required(:content_index) => integer(),
                                       required(:item_id) => String.t(),
                                       required(:output_index) => integer(),
                                       required(:refusal) => String.t(),
                                       required(:sequence_number) => integer(),
                                       optional(:stream_id) => String.t(),
                                       required(:type) => :"response.refusal.done"
                                     })
                                  | %{
                                      required(:content_index) => integer(),
                                      required(:delta) => String.t(),
                                      required(:item_id) => String.t(),
                                      required(:logprobs) =>
                                        list(ExOpenAI.Components.ResponseLogProb.t()),
                                      required(:output_index) => integer(),
                                      required(:sequence_number) => integer(),
                                      optional(:stream_id) => String.t(),
                                      required(:type) => :"response.output_text.delta"
                                    })
                                 | %{
                                     required(:content_index) => integer(),
                                     required(:item_id) => String.t(),
                                     required(:logprobs) =>
                                       list(ExOpenAI.Components.ResponseLogProb.t()),
                                     required(:output_index) => integer(),
                                     required(:sequence_number) => integer(),
                                     optional(:stream_id) => String.t(),
                                     required(:text) => String.t(),
                                     required(:type) => :"response.output_text.done"
                                   })
                                | %{
                                    required(:item_id) => String.t(),
                                    required(:output_index) => integer(),
                                    required(:sequence_number) => integer(),
                                    optional(:stream_id) => String.t(),
                                    required(:type) => :"response.web_search_call.completed"
                                  })
                               | %{
                                   required(:item_id) => String.t(),
                                   required(:output_index) => integer(),
                                   required(:sequence_number) => integer(),
                                   optional(:stream_id) => String.t(),
                                   required(:type) => :"response.web_search_call.in_progress"
                                 })
                              | %{
                                  required(:item_id) => String.t(),
                                  required(:output_index) => integer(),
                                  required(:sequence_number) => integer(),
                                  optional(:stream_id) => String.t(),
                                  required(:type) => :"response.web_search_call.searching"
                                })
                             | %{
                                 required(:item_id) => String.t(),
                                 required(:output_index) => integer(),
                                 required(:sequence_number) => integer(),
                                 optional(:stream_id) => String.t(),
                                 required(:type) => :"response.image_generation_call.completed"
                               })
                            | %{
                                required(:item_id) => String.t(),
                                required(:output_index) => integer(),
                                required(:sequence_number) => integer(),
                                optional(:stream_id) => String.t(),
                                required(:type) => :"response.image_generation_call.generating"
                              })
                           | %{
                               required(:item_id) => String.t(),
                               required(:output_index) => integer(),
                               required(:sequence_number) => integer(),
                               optional(:stream_id) => String.t(),
                               required(:type) => :"response.image_generation_call.in_progress"
                             })
                          | %{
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
                             required(:delta) => String.t(),
                             required(:item_id) => String.t(),
                             required(:output_index) => integer(),
                             required(:sequence_number) => integer(),
                             optional(:stream_id) => String.t(),
                             required(:type) => :"response.mcp_call_arguments.delta"
                           })
                        | %{
                            required(:arguments) => String.t(),
                            required(:item_id) => String.t(),
                            required(:output_index) => integer(),
                            required(:sequence_number) => integer(),
                            optional(:stream_id) => String.t(),
                            required(:type) => :"response.mcp_call_arguments.done"
                          })
                       | %{
                           required(:item_id) => String.t(),
                           required(:output_index) => integer(),
                           required(:sequence_number) => integer(),
                           optional(:stream_id) => String.t(),
                           required(:type) => :"response.mcp_call.completed"
                         })
                      | %{
                          required(:item_id) => String.t(),
                          required(:output_index) => integer(),
                          required(:sequence_number) => integer(),
                          optional(:stream_id) => String.t(),
                          required(:type) => :"response.mcp_call.failed"
                        })
                     | %{
                         required(:item_id) => String.t(),
                         required(:output_index) => integer(),
                         required(:sequence_number) => integer(),
                         optional(:stream_id) => String.t(),
                         required(:type) => :"response.mcp_call.in_progress"
                       })
                    | %{
                        required(:item_id) => String.t(),
                        required(:output_index) => integer(),
                        required(:sequence_number) => integer(),
                        optional(:stream_id) => String.t(),
                        required(:type) => :"response.mcp_list_tools.completed"
                      })
                   | %{
                       required(:item_id) => String.t(),
                       required(:output_index) => integer(),
                       required(:sequence_number) => integer(),
                       optional(:stream_id) => String.t(),
                       required(:type) => :"response.mcp_list_tools.failed"
                     })
                  | %{
                      required(:item_id) => String.t(),
                      required(:output_index) => integer(),
                      required(:sequence_number) => integer(),
                      optional(:stream_id) => String.t(),
                      required(:type) => :"response.mcp_list_tools.in_progress"
                    })
                 | %{
                     required(:annotation) => ExOpenAI.Components.Annotation.t() | nil,
                     required(:annotation_index) => integer(),
                     required(:content_index) => integer(),
                     required(:item_id) => String.t(),
                     required(:output_index) => integer(),
                     required(:sequence_number) => integer(),
                     optional(:stream_id) => String.t(),
                     required(:type) => :"response.output_text.annotation.added"
                   })
                | %{
                    required(:response) => ExOpenAI.Components.Response.t(),
                    required(:sequence_number) => integer(),
                    optional(:stream_id) => String.t(),
                    required(:type) => :"response.queued"
                  })
               | %{
                   required(:delta) => String.t(),
                   required(:item_id) => String.t(),
                   required(:output_index) => integer(),
                   required(:sequence_number) => integer(),
                   optional(:stream_id) => String.t(),
                   required(:type) => :"response.custom_tool_call_input.delta"
                 })
              | %{
                  required(:input) => String.t(),
                  required(:item_id) => String.t(),
                  required(:output_index) => integer(),
                  required(:sequence_number) => integer(),
                  optional(:stream_id) => String.t(),
                  required(:type) => :"response.custom_tool_call_input.done"
                })
             | ExOpenAI.Components.ResponseWsError.t())
            | ExOpenAI.Components.ResponseSteerAcceptedEvent.t())
           | ExOpenAI.Components.ResponseSteerPendingEvent.t())
          | ExOpenAI.Components.ResponseSteerFailedEvent.t()
  @type input() ::
          ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((%{
                                                                        required(:delta) =>
                                                                          String.t(),
                                                                        required(:sequence_number) =>
                                                                          integer(),
                                                                        optional(:stream_id) =>
                                                                          String.t(),
                                                                        required(:type) =>
                                                                          :"response.audio.delta"
                                                                          | String.t()
                                                                      }
                                                                      | %{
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
                                                                        required(:sequence_number) =>
                                                                          integer(),
                                                                        optional(:stream_id) =>
                                                                          String.t(),
                                                                        required(:type) =>
                                                                          :"response.audio.transcript.done"
                                                                          | String.t()
                                                                      })
                                                                   | %{
                                                                       required(:delta) =>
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
                                                                         :"response.code_interpreter_call_code.delta"
                                                                         | String.t()
                                                                     })
                                                                  | %{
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
                                                                 required(:response) =>
                                                                   ExOpenAI.Components.Response.input(),
                                                                 required(:sequence_number) =>
                                                                   integer(),
                                                                 optional(:stream_id) =>
                                                                   String.t(),
                                                                 required(:type) =>
                                                                   :"response.completed"
                                                                   | String.t()
                                                               })
                                                            | %{
                                                                required(:content_index) =>
                                                                  integer(),
                                                                required(:item_id) => String.t(),
                                                                required(:output_index) =>
                                                                  integer(),
                                                                required(:part) =>
                                                                  ExOpenAI.Components.OutputContent.input(),
                                                                required(:sequence_number) =>
                                                                  integer(),
                                                                optional(:stream_id) =>
                                                                  String.t(),
                                                                required(:type) =>
                                                                  :"response.content_part.added"
                                                                  | String.t()
                                                              })
                                                           | %{
                                                               required(:content_index) =>
                                                                 integer(),
                                                               required(:item_id) => String.t(),
                                                               required(:output_index) =>
                                                                 integer(),
                                                               required(:part) =>
                                                                 ExOpenAI.Components.OutputContent.input(),
                                                               required(:sequence_number) =>
                                                                 integer(),
                                                               optional(:stream_id) => String.t(),
                                                               required(:type) =>
                                                                 :"response.content_part.done"
                                                                 | String.t()
                                                             })
                                                          | %{
                                                              required(:response) =>
                                                                ExOpenAI.Components.Response.input(),
                                                              required(:sequence_number) =>
                                                                integer(),
                                                              optional(:stream_id) => String.t(),
                                                              required(:type) =>
                                                                :"response.created" | String.t()
                                                            })
                                                         | %{
                                                             required(:item_id) => String.t(),
                                                             required(:output_index) => integer(),
                                                             required(:sequence_number) =>
                                                               integer(),
                                                             optional(:stream_id) => String.t(),
                                                             required(:type) =>
                                                               :"response.file_search_call.completed"
                                                               | String.t()
                                                           })
                                                        | %{
                                                            required(:item_id) => String.t(),
                                                            required(:output_index) => integer(),
                                                            required(:sequence_number) =>
                                                              integer(),
                                                            optional(:stream_id) => String.t(),
                                                            required(:type) =>
                                                              :"response.file_search_call.in_progress"
                                                              | String.t()
                                                          })
                                                       | %{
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
                                                          required(:delta) => String.t(),
                                                          required(:item_id) => String.t(),
                                                          required(:output_index) => integer(),
                                                          required(:sequence_number) => integer(),
                                                          optional(:stream_id) => String.t(),
                                                          required(:type) =>
                                                            :"response.function_call_arguments.delta"
                                                            | String.t()
                                                        })
                                                     | %{
                                                         required(:arguments) => String.t(),
                                                         required(:item_id) => String.t(),
                                                         required(:output_index) => integer(),
                                                         required(:sequence_number) => integer(),
                                                         optional(:stream_id) => String.t(),
                                                         required(:type) =>
                                                           :"response.function_call_arguments.done"
                                                           | String.t()
                                                       })
                                                    | %{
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
                                                     required(:command_index) => integer(),
                                                     required(:delta) =>
                                                       ExOpenAI.Components.ShellCallOutputDelta.input(),
                                                     required(:item_id) => String.t(),
                                                     required(:output_index) => integer(),
                                                     required(:sequence_number) => integer(),
                                                     optional(:stream_id) => String.t(),
                                                     required(:type) =>
                                                       :"response.shell_call_output_content.delta"
                                                       | String.t()
                                                   })
                                                | %{
                                                    required(:command_index) => integer(),
                                                    required(:item_id) => String.t(),
                                                    required(:output) =>
                                                      list(
                                                        ExOpenAI.Components.FunctionShellCallOutputContent.input()
                                                      ),
                                                    required(:output_index) => integer(),
                                                    required(:sequence_number) => integer(),
                                                    optional(:stream_id) => String.t(),
                                                    required(:type) =>
                                                      :"response.shell_call_output_content.done"
                                                      | String.t()
                                                  })
                                               | %{
                                                   required(:response) =>
                                                     ExOpenAI.Components.Response.input(),
                                                   required(:sequence_number) => integer(),
                                                   optional(:stream_id) => String.t(),
                                                   required(:type) =>
                                                     :"response.in_progress" | String.t()
                                                 })
                                              | %{
                                                  required(:response) =>
                                                    ExOpenAI.Components.Response.input(),
                                                  required(:sequence_number) => integer(),
                                                  optional(:stream_id) => String.t(),
                                                  required(:type) =>
                                                    :"response.failed" | String.t()
                                                })
                                             | %{
                                                 required(:response) =>
                                                   ExOpenAI.Components.Response.input(),
                                                 required(:sequence_number) => integer(),
                                                 optional(:stream_id) => String.t(),
                                                 required(:type) =>
                                                   :"response.incomplete" | String.t()
                                               })
                                            | %{
                                                required(:item) =>
                                                  ExOpenAI.Components.OutputItem.input(),
                                                required(:output_index) => integer(),
                                                required(:sequence_number) => integer(),
                                                optional(:stream_id) => String.t(),
                                                required(:type) =>
                                                  :"response.output_item.added" | String.t()
                                              })
                                           | %{
                                               required(:item) =>
                                                 ExOpenAI.Components.OutputItem.input(),
                                               required(:output_index) => integer(),
                                               required(:sequence_number) => integer(),
                                               optional(:stream_id) => String.t(),
                                               required(:type) =>
                                                 :"response.output_item.done" | String.t()
                                             })
                                          | %{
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
                                           required(:item_id) => String.t(),
                                           required(:output_index) => integer(),
                                           required(:sequence_number) => integer(),
                                           optional(:stream_id) => String.t(),
                                           required(:summary_index) => integer(),
                                           required(:text) => String.t(),
                                           required(:type) =>
                                             :"response.reasoning_summary_text.done" | String.t()
                                         })
                                      | %{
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
                                        required(:content_index) => integer(),
                                        required(:delta) => String.t(),
                                        required(:item_id) => String.t(),
                                        required(:output_index) => integer(),
                                        required(:sequence_number) => integer(),
                                        optional(:stream_id) => String.t(),
                                        required(:type) => :"response.refusal.delta" | String.t()
                                      })
                                   | %{
                                       required(:content_index) => integer(),
                                       required(:item_id) => String.t(),
                                       required(:output_index) => integer(),
                                       required(:refusal) => String.t(),
                                       required(:sequence_number) => integer(),
                                       optional(:stream_id) => String.t(),
                                       required(:type) => :"response.refusal.done" | String.t()
                                     })
                                  | %{
                                      required(:content_index) => integer(),
                                      required(:delta) => String.t(),
                                      required(:item_id) => String.t(),
                                      required(:logprobs) =>
                                        list(ExOpenAI.Components.ResponseLogProb.input()),
                                      required(:output_index) => integer(),
                                      required(:sequence_number) => integer(),
                                      optional(:stream_id) => String.t(),
                                      required(:type) =>
                                        :"response.output_text.delta" | String.t()
                                    })
                                 | %{
                                     required(:content_index) => integer(),
                                     required(:item_id) => String.t(),
                                     required(:logprobs) =>
                                       list(ExOpenAI.Components.ResponseLogProb.input()),
                                     required(:output_index) => integer(),
                                     required(:sequence_number) => integer(),
                                     optional(:stream_id) => String.t(),
                                     required(:text) => String.t(),
                                     required(:type) => :"response.output_text.done" | String.t()
                                   })
                                | %{
                                    required(:item_id) => String.t(),
                                    required(:output_index) => integer(),
                                    required(:sequence_number) => integer(),
                                    optional(:stream_id) => String.t(),
                                    required(:type) =>
                                      :"response.web_search_call.completed" | String.t()
                                  })
                               | %{
                                   required(:item_id) => String.t(),
                                   required(:output_index) => integer(),
                                   required(:sequence_number) => integer(),
                                   optional(:stream_id) => String.t(),
                                   required(:type) =>
                                     :"response.web_search_call.in_progress" | String.t()
                                 })
                              | %{
                                  required(:item_id) => String.t(),
                                  required(:output_index) => integer(),
                                  required(:sequence_number) => integer(),
                                  optional(:stream_id) => String.t(),
                                  required(:type) =>
                                    :"response.web_search_call.searching" | String.t()
                                })
                             | %{
                                 required(:item_id) => String.t(),
                                 required(:output_index) => integer(),
                                 required(:sequence_number) => integer(),
                                 optional(:stream_id) => String.t(),
                                 required(:type) =>
                                   :"response.image_generation_call.completed" | String.t()
                               })
                            | %{
                                required(:item_id) => String.t(),
                                required(:output_index) => integer(),
                                required(:sequence_number) => integer(),
                                optional(:stream_id) => String.t(),
                                required(:type) =>
                                  :"response.image_generation_call.generating" | String.t()
                              })
                           | %{
                               required(:item_id) => String.t(),
                               required(:output_index) => integer(),
                               required(:sequence_number) => integer(),
                               optional(:stream_id) => String.t(),
                               required(:type) =>
                                 :"response.image_generation_call.in_progress" | String.t()
                             })
                          | %{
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
                             required(:delta) => String.t(),
                             required(:item_id) => String.t(),
                             required(:output_index) => integer(),
                             required(:sequence_number) => integer(),
                             optional(:stream_id) => String.t(),
                             required(:type) => :"response.mcp_call_arguments.delta" | String.t()
                           })
                        | %{
                            required(:arguments) => String.t(),
                            required(:item_id) => String.t(),
                            required(:output_index) => integer(),
                            required(:sequence_number) => integer(),
                            optional(:stream_id) => String.t(),
                            required(:type) => :"response.mcp_call_arguments.done" | String.t()
                          })
                       | %{
                           required(:item_id) => String.t(),
                           required(:output_index) => integer(),
                           required(:sequence_number) => integer(),
                           optional(:stream_id) => String.t(),
                           required(:type) => :"response.mcp_call.completed" | String.t()
                         })
                      | %{
                          required(:item_id) => String.t(),
                          required(:output_index) => integer(),
                          required(:sequence_number) => integer(),
                          optional(:stream_id) => String.t(),
                          required(:type) => :"response.mcp_call.failed" | String.t()
                        })
                     | %{
                         required(:item_id) => String.t(),
                         required(:output_index) => integer(),
                         required(:sequence_number) => integer(),
                         optional(:stream_id) => String.t(),
                         required(:type) => :"response.mcp_call.in_progress" | String.t()
                       })
                    | %{
                        required(:item_id) => String.t(),
                        required(:output_index) => integer(),
                        required(:sequence_number) => integer(),
                        optional(:stream_id) => String.t(),
                        required(:type) => :"response.mcp_list_tools.completed" | String.t()
                      })
                   | %{
                       required(:item_id) => String.t(),
                       required(:output_index) => integer(),
                       required(:sequence_number) => integer(),
                       optional(:stream_id) => String.t(),
                       required(:type) => :"response.mcp_list_tools.failed" | String.t()
                     })
                  | %{
                      required(:item_id) => String.t(),
                      required(:output_index) => integer(),
                      required(:sequence_number) => integer(),
                      optional(:stream_id) => String.t(),
                      required(:type) => :"response.mcp_list_tools.in_progress" | String.t()
                    })
                 | %{
                     required(:annotation) => ExOpenAI.Components.Annotation.input() | nil,
                     required(:annotation_index) => integer(),
                     required(:content_index) => integer(),
                     required(:item_id) => String.t(),
                     required(:output_index) => integer(),
                     required(:sequence_number) => integer(),
                     optional(:stream_id) => String.t(),
                     required(:type) => :"response.output_text.annotation.added" | String.t()
                   })
                | %{
                    required(:response) => ExOpenAI.Components.Response.input(),
                    required(:sequence_number) => integer(),
                    optional(:stream_id) => String.t(),
                    required(:type) => :"response.queued" | String.t()
                  })
               | %{
                   required(:delta) => String.t(),
                   required(:item_id) => String.t(),
                   required(:output_index) => integer(),
                   required(:sequence_number) => integer(),
                   optional(:stream_id) => String.t(),
                   required(:type) => :"response.custom_tool_call_input.delta" | String.t()
                 })
              | %{
                  required(:input) => String.t(),
                  required(:item_id) => String.t(),
                  required(:output_index) => integer(),
                  required(:sequence_number) => integer(),
                  optional(:stream_id) => String.t(),
                  required(:type) => :"response.custom_tool_call_input.done" | String.t()
                })
             | ExOpenAI.Components.ResponseWsError.input())
            | ExOpenAI.Components.ResponseSteerAcceptedEvent.input())
           | ExOpenAI.Components.ResponseSteerPendingEvent.input())
          | ExOpenAI.Components.ResponseSteerFailedEvent.input()
end
