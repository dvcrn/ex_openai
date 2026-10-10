defmodule ExOpenAI.Components.SessionTurnErrorCodeResource do
  @moduledoc """
  Stable public categories for session request failures.

  ## Type

  `:context_length_exceeded | :session_budget_exceeded | :usage_limit_exceeded | :project_spend_limit_exceeded | :organization_spend_limit_exceeded | :organization_usage_limit_exceeded | :billing_not_active | :credit_balance_exhausted | :rate_limit_exceeded | :flex_unavailable | :server_overloaded | :cyber_policy | :misalignment_policy_violation | :connection_failed | :server_error | :authentication_error | :invalid_request | :resource_not_found | :sandbox_error | :executor_version_incompatible | :active_turn_not_steerable | :request_timeout | :internal_error`

  ## Allowed Values

  `"context_length_exceeded"`, `"session_budget_exceeded"`, `"usage_limit_exceeded"`, `"project_spend_limit_exceeded"`, `"organization_spend_limit_exceeded"`, `"organization_usage_limit_exceeded"`, `"billing_not_active"`, `"credit_balance_exhausted"`, `"rate_limit_exceeded"`, `"flex_unavailable"`, `"server_overloaded"`, `"cyber_policy"`, `"misalignment_policy_violation"`, `"connection_failed"`, `"server_error"`, `"authentication_error"`, `"invalid_request"`, `"resource_not_found"`, `"sandbox_error"`, `"executor_version_incompatible"`, `"active_turn_not_steerable"`, `"request_timeout"`, `"internal_error"`
  """
  @type t() ::
          (((((((((((((((((((((:context_length_exceeded | :session_budget_exceeded)
                              | :usage_limit_exceeded)
                             | :project_spend_limit_exceeded)
                            | :organization_spend_limit_exceeded)
                           | :organization_usage_limit_exceeded)
                          | :billing_not_active)
                         | :credit_balance_exhausted)
                        | :rate_limit_exceeded)
                       | :flex_unavailable)
                      | :server_overloaded)
                     | :cyber_policy)
                    | :misalignment_policy_violation)
                   | :connection_failed)
                  | :server_error)
                 | :authentication_error)
                | :invalid_request)
               | :resource_not_found)
              | :sandbox_error)
             | :executor_version_incompatible)
            | :active_turn_not_steerable)
           | :request_timeout)
          | :internal_error
  @type input() ::
          ((((((((((((((((((((((:context_length_exceeded | :session_budget_exceeded)
                               | :usage_limit_exceeded)
                              | :project_spend_limit_exceeded)
                             | :organization_spend_limit_exceeded)
                            | :organization_usage_limit_exceeded)
                           | :billing_not_active)
                          | :credit_balance_exhausted)
                         | :rate_limit_exceeded)
                        | :flex_unavailable)
                       | :server_overloaded)
                      | :cyber_policy)
                     | :misalignment_policy_violation)
                    | :connection_failed)
                   | :server_error)
                  | :authentication_error)
                 | :invalid_request)
                | :resource_not_found)
               | :sandbox_error)
              | :executor_version_incompatible)
             | :active_turn_not_steerable)
            | :request_timeout)
           | :internal_error)
          | String.t()
end
