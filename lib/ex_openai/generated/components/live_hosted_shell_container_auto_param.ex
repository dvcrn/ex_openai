defmodule ExOpenAI.Components.LiveHostedShellContainerAutoParam do
  use ExOpenAI.Jason

  @moduledoc """
  Module for representing the OpenAI schema LiveHostedShellContainerAutoParam.

  ## Fields

  * `:file_ids` - **optional** - `list(String.t()) | nil`

  * `:memory_limit` - **optional** - `ExOpenAI.Components.LiveContainerMemoryLimit.t() | nil`

  * `:network_policy` - **optional** - `ExOpenAI.Components.LiveContainerNetworkPolicyDisabledParam.t() | ExOpenAI.Components.LiveHostedShellNetworkPolicyAllowlistParam.t() | nil`

  * `:skills` - **optional** - `list( ExOpenAI.Components.LiveSkillReferenceParam.t() | ExOpenAI.Components.LiveInlineSkillParam.t() ) | nil`

  * `:type` - **required** - `:container_auto`
    Automatically creates a container for this request
    Allowed values: `"container_auto"`
    Default: `"container_auto"`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          file_ids: (list(String.t()) | nil) | nil,
          memory_limit: (ExOpenAI.Components.LiveContainerMemoryLimit.t() | nil) | nil,
          network_policy:
            ((ExOpenAI.Components.LiveContainerNetworkPolicyDisabledParam.t()
              | ExOpenAI.Components.LiveHostedShellNetworkPolicyAllowlistParam.t())
             | nil)
            | nil,
          skills:
            (list(
               ExOpenAI.Components.LiveSkillReferenceParam.t()
               | ExOpenAI.Components.LiveInlineSkillParam.t()
             )
             | nil)
            | nil,
          type: :container_auto
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              optional(:file_ids) => list(String.t()) | nil,
              optional(:memory_limit) =>
                ExOpenAI.Components.LiveContainerMemoryLimit.input() | nil,
              optional(:network_policy) =>
                (ExOpenAI.Components.LiveContainerNetworkPolicyDisabledParam.input()
                 | ExOpenAI.Components.LiveHostedShellNetworkPolicyAllowlistParam.input())
                | nil,
              optional(:skills) =>
                list(
                  ExOpenAI.Components.LiveSkillReferenceParam.input()
                  | ExOpenAI.Components.LiveInlineSkillParam.input()
                )
                | nil,
              required(:type) => :container_auto | String.t()
            }
  defstruct [:file_ids, :memory_limit, :network_policy, :skills, :type]
end
