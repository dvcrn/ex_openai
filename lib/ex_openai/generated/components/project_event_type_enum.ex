defmodule ExOpenAI.Components.ProjectEventTypeEnum do
  @moduledoc """
  Module for representing the OpenAI schema ProjectEventTypeEnum.

  ## Type

  `:"batch.completed" | :"batch.failed" | :"batch.expired" | :"batch.cancelled" | :"response.completed" | :"response.failed" | :"response.cancelled" | :"response.incomplete" | :"eval.run.succeeded" | :"eval.run.failed" | :"eval.run.canceled" | :"fine_tuning.job.succeeded" | :"fine_tuning.job.failed" | :"fine_tuning.job.cancelled" | :"realtime.call.incoming" | :"video.completed" | :"video.failed" | :"agent.environment.ready" | :"agent.environment.failed" | :"agent.environment.suspended" | :"agent.environment.expired" | :"agent.session.created" | :"agent.session.action_required" | :"agent.session.in_progress" | :"agent.session.idle" | :"agent.session.failed" | :"safety.alert.created"`

  ## Allowed Values

  `"batch.completed"`, `"batch.failed"`, `"batch.expired"`, `"batch.cancelled"`, `"response.completed"`, `"response.failed"`, `"response.cancelled"`, `"response.incomplete"`, `"eval.run.succeeded"`, `"eval.run.failed"`, `"eval.run.canceled"`, `"fine_tuning.job.succeeded"`, `"fine_tuning.job.failed"`, `"fine_tuning.job.cancelled"`, `"realtime.call.incoming"`, `"video.completed"`, `"video.failed"`, `"agent.environment.ready"`, `"agent.environment.failed"`, `"agent.environment.suspended"`, `"agent.environment.expired"`, `"agent.session.created"`, `"agent.session.action_required"`, `"agent.session.in_progress"`, `"agent.session.idle"`, `"agent.session.failed"`, `"safety.alert.created"`
  """
  @type t() ::
          (((((((((((((((((((((((((:"batch.completed" | :"batch.failed") | :"batch.expired")
                                 | :"batch.cancelled")
                                | :"response.completed")
                               | :"response.failed")
                              | :"response.cancelled")
                             | :"response.incomplete")
                            | :"eval.run.succeeded")
                           | :"eval.run.failed")
                          | :"eval.run.canceled")
                         | :"fine_tuning.job.succeeded")
                        | :"fine_tuning.job.failed")
                       | :"fine_tuning.job.cancelled")
                      | :"realtime.call.incoming")
                     | :"video.completed")
                    | :"video.failed")
                   | :"agent.environment.ready")
                  | :"agent.environment.failed")
                 | :"agent.environment.suspended")
                | :"agent.environment.expired")
               | :"agent.session.created")
              | :"agent.session.action_required")
             | :"agent.session.in_progress")
            | :"agent.session.idle")
           | :"agent.session.failed")
          | :"safety.alert.created"
  @type input() ::
          ((((((((((((((((((((((((((:"batch.completed" | :"batch.failed") | :"batch.expired")
                                  | :"batch.cancelled")
                                 | :"response.completed")
                                | :"response.failed")
                               | :"response.cancelled")
                              | :"response.incomplete")
                             | :"eval.run.succeeded")
                            | :"eval.run.failed")
                           | :"eval.run.canceled")
                          | :"fine_tuning.job.succeeded")
                         | :"fine_tuning.job.failed")
                        | :"fine_tuning.job.cancelled")
                       | :"realtime.call.incoming")
                      | :"video.completed")
                     | :"video.failed")
                    | :"agent.environment.ready")
                   | :"agent.environment.failed")
                  | :"agent.environment.suspended")
                 | :"agent.environment.expired")
                | :"agent.session.created")
               | :"agent.session.action_required")
              | :"agent.session.in_progress")
             | :"agent.session.idle")
            | :"agent.session.failed")
           | :"safety.alert.created")
          | String.t()
end
