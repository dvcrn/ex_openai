defmodule ExOpenAI.Components.BetaResponseSteerRequiredInput do
  @moduledoc """
  An input stub identifying an outstanding client-owned tool result or
  approval decision. Copy the stub and fill the result fields using the
  corresponding `response.create` input schema. Use saved results without
  rerunning the tool. The server does not supply results, approval decisions,
  or safety acknowledgements in these stubs.


  ## Type

  `%{ required(:call_id) => String.t(), required(:name) => String.t(), required(:type) => :function_call_output } | %{required(:call_id) => String.t(), required(:type) => :custom_tool_call_output} | %{required(:call_id) => String.t(), required(:type) => :computer_call_output} | %{required(:call_id) => String.t(), required(:type) => :shell_call_output} | %{required(:call_id) => String.t(), required(:type) => :apply_patch_call_output} | %{ required(:call_id) => String.t(), required(:execution) => :client, required(:type) => :tool_search_output } | %{required(:approval_request_id) => String.t(), required(:type) => :mcp_approval_response}`
  """
  @type t() ::
          (((((%{
                 required(:call_id) => String.t(),
                 required(:name) => String.t(),
                 required(:type) => :function_call_output
               }
               | %{required(:call_id) => String.t(), required(:type) => :custom_tool_call_output})
              | %{required(:call_id) => String.t(), required(:type) => :computer_call_output})
             | %{required(:call_id) => String.t(), required(:type) => :shell_call_output})
            | %{required(:call_id) => String.t(), required(:type) => :apply_patch_call_output})
           | %{
               required(:call_id) => String.t(),
               required(:execution) => :client,
               required(:type) => :tool_search_output
             })
          | %{
              required(:approval_request_id) => String.t(),
              required(:type) => :mcp_approval_response
            }
  @type input() ::
          (((((%{
                 required(:call_id) => String.t(),
                 required(:name) => String.t(),
                 required(:type) => :function_call_output | String.t()
               }
               | %{
                   required(:call_id) => String.t(),
                   required(:type) => :custom_tool_call_output | String.t()
                 })
              | %{
                  required(:call_id) => String.t(),
                  required(:type) => :computer_call_output | String.t()
                })
             | %{
                 required(:call_id) => String.t(),
                 required(:type) => :shell_call_output | String.t()
               })
            | %{
                required(:call_id) => String.t(),
                required(:type) => :apply_patch_call_output | String.t()
              })
           | %{
               required(:call_id) => String.t(),
               required(:execution) => :client | String.t(),
               required(:type) => :tool_search_output | String.t()
             })
          | %{
              required(:approval_request_id) => String.t(),
              required(:type) => :mcp_approval_response | String.t()
            }
end
