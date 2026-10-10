defmodule ExOpenAI.Components.FineTuningJob do
  use ExOpenAI.Jason

  @moduledoc """
  The `fine_tuning.job` object represents a fine-tuning job that has been created through the API.


  ## Fields

  * `:created_at` - **required** - `integer()`
    The Unix timestamp (in seconds) for when the fine-tuning job was created.
    Format: `unixtime`

  * `:error` - **required** - `%{ required(:code) => String.t(), required(:message) => String.t(), required(:param) => String.t() | nil } | nil | map()`

  * `:estimated_finish` - **optional** - `integer() | nil`

  * `:fine_tuned_model` - **required** - `String.t() | nil`

  * `:finished_at` - **required** - `integer() | nil`

  * `:hyperparameters` - **optional** - `%{ optional(:batch_size) => :auto | integer() | nil, optional(:learning_rate_multiplier) => :auto | number(), optional(:n_epochs) => :auto | integer() } | nil`
    The hyperparameters used for the fine-tuning job. This value will only be returned when running `supervised` jobs.

  * `:id` - **required** - `String.t()`
    The object identifier, which can be referenced in the API endpoints.

  * `:integrations` - **optional** - `list(ExOpenAI.Components.FineTuningIntegration.t()) | nil`

  * `:metadata` - **optional** - `ExOpenAI.Components.Metadata.t()`

  * `:method` - **optional** - `ExOpenAI.Components.FineTuneMethod.t() | nil`

  * `:model` - **required** - `String.t()`
    The base model that is being fine-tuned.

  * `:object` - **required** - `:"fine_tuning.job"`
    The object type, which is always "fine_tuning.job".
    Allowed values: `"fine_tuning.job"`

  * `:organization_id` - **required** - `String.t()`
    The organization that owns the fine-tuning job.

  * `:result_files` - **required** - `list(String.t())`
    The compiled results file ID(s) for the fine-tuning job. You can retrieve the results with the [Files API](https://developers.openai.com/api/reference/resources/files/methods/content).

  * `:seed` - **required** - `integer() | nil`
    The seed used for the fine-tuning job.

  * `:status` - **required** - `:validating_files | :queued | :running | :succeeded | :failed | :cancelled | :pausing | :paused`
    The current status of the fine-tuning job, which can be `validating_files`, `queued`, `running`, `pausing`, `paused`, `succeeded`, `failed`, or `cancelled`.
    Allowed values: `"validating_files"`, `"queued"`, `"running"`, `"succeeded"`, `"failed"`, `"cancelled"`, `"pausing"`, `"paused"`

  * `:trained_tokens` - **required** - `integer() | nil`

  * `:training_file` - **required** - `String.t()`
    The file ID used for training. You can retrieve the training data with the [Files API](https://developers.openai.com/api/reference/resources/files/methods/content).

  * `:validation_file` - **required** - `String.t() | nil`
  """
  @type t() :: %{
          __struct__: __MODULE__,
          created_at: integer(),
          error:
            (%{
               required(:code) => String.t(),
               required(:message) => String.t(),
               required(:param) => String.t() | nil
             }
             | nil)
            | map(),
          estimated_finish: (integer() | nil) | nil,
          fine_tuned_model: String.t() | nil,
          finished_at: integer() | nil,
          hyperparameters:
            %{
              optional(:batch_size) => (:auto | integer()) | nil,
              optional(:learning_rate_multiplier) => :auto | number(),
              optional(:n_epochs) => :auto | integer()
            }
            | nil,
          id: String.t(),
          integrations: (list(ExOpenAI.Components.FineTuningIntegration.t()) | nil) | nil,
          metadata: ExOpenAI.Components.Metadata.t() | nil,
          method: (ExOpenAI.Components.FineTuneMethod.t() | nil) | nil,
          model: String.t(),
          object: :"fine_tuning.job",
          organization_id: String.t(),
          result_files: list(String.t()),
          seed: integer() | nil,
          status:
            ((((((:validating_files | :queued) | :running) | :succeeded) | :failed) | :cancelled)
             | :pausing)
            | :paused,
          trained_tokens: integer() | nil,
          training_file: String.t(),
          validation_file: String.t() | nil
        }
  @typedoc "Accepted struct or atom-keyed input map."
  @type input() ::
          t()
          | %{
              required(:created_at) => integer(),
              required(:error) =>
                (%{
                   required(:code) => String.t(),
                   required(:message) => String.t(),
                   required(:param) => String.t() | nil
                 }
                 | nil)
                | map(),
              optional(:estimated_finish) => integer() | nil,
              required(:fine_tuned_model) => String.t() | nil,
              required(:finished_at) => integer() | nil,
              optional(:hyperparameters) =>
                %{
                  optional(:batch_size) => ((:auto | String.t()) | integer()) | nil,
                  optional(:learning_rate_multiplier) => (:auto | String.t()) | number(),
                  optional(:n_epochs) => (:auto | String.t()) | integer()
                }
                | nil,
              required(:id) => String.t(),
              optional(:integrations) =>
                list(ExOpenAI.Components.FineTuningIntegration.input()) | nil,
              optional(:metadata) => ExOpenAI.Components.Metadata.input(),
              optional(:method) => ExOpenAI.Components.FineTuneMethod.input() | nil,
              required(:model) => String.t(),
              required(:object) => :"fine_tuning.job" | String.t(),
              required(:organization_id) => String.t(),
              required(:result_files) => list(String.t()),
              required(:seed) => integer() | nil,
              required(:status) =>
                (((((((:validating_files | :queued) | :running) | :succeeded) | :failed)
                   | :cancelled)
                  | :pausing)
                 | :paused)
                | String.t(),
              required(:trained_tokens) => integer() | nil,
              required(:training_file) => String.t(),
              required(:validation_file) => String.t() | nil
            }
  defstruct [
    :created_at,
    :error,
    :estimated_finish,
    :fine_tuned_model,
    :finished_at,
    :hyperparameters,
    :id,
    :integrations,
    :metadata,
    :method,
    :model,
    :object,
    :organization_id,
    :result_files,
    :seed,
    :status,
    :trained_tokens,
    :training_file,
    :validation_file
  ]
end
