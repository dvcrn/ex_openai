defmodule ExOpenAI.Agents do
  @moduledoc """
  Functions for the OpenAI agents API.
  """
  (
    @doc """
    List agents

    Lists reusable agents in the current project. See [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agents_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agents(opts :: [list_agents_opt()]) ::
              {:ok, ExOpenAI.Components.AgentListResource.t()} | {:error, any()}
    )

    def list_agents(opts \\ []) do
      url = "/agents"
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/AgentListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create an agent

    Creates a reusable agent without storing credentials. See [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).

    ## Options

    * `instructions` - **optional** - `String.t() | nil`
      Additional instructions appended to the agent's default base instructions. Omit or set to null to add no custom instructions.
      Constraints: minLength: 0, maxLength: 1048576

    * `metadata` - **optional** - `map() | nil`
      Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters. Omission or null defaults to an empty map.

    * `model` - **optional** - `String.t()`
      The model to use for the agent. The requested model name is preserved.
      Constraints: minLength: 0, maxLength: 1048576

    * `multi_agent` - **optional** - `ExOpenAI.Components.MultiAgentConfigCurrentParam.input() | nil`
      Configuration for creating and coordinating subagents. Subagent tools are disabled by default.

    * `name` - **optional** - `String.t() | nil`
      A human-readable name for the agent. Omission or null leaves the agent unnamed.
      Constraints: minLength: 0, maxLength: 128

    * `reasoning` - **optional** - `ExOpenAI.Components.ReasoningParam.input() | nil`
      Configuration for model reasoning. Omission uses the model's default effort.

    * `service_tier` - **optional** - `ExOpenAI.Components.ServiceTierParam.input() | nil`
      The service tier used for model requests. Defaults to `auto`.

    * `text` - **optional** - `ExOpenAI.Components.TextParam.input() | nil`
      Configuration for generated text. Defaults to the `text` format and medium verbosity.

    * `tools` - **optional** - `list(ExOpenAI.Components.PersistedAgentToolConfigParam.input()) | nil`
      Tools available to the agent. Defaults to an empty list. The tool list must fit within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
      Constraints: minItems: 0, maxItems: 2000
    """
    (
      @type create_agent_opt() ::
              (((((((({:instructions, String.t() | nil} | {:metadata, map() | nil})
                     | {:model, String.t()})
                    | {:multi_agent,
                       ExOpenAI.Components.MultiAgentConfigCurrentParam.input() | nil})
                   | {:name, String.t() | nil})
                  | {:reasoning, ExOpenAI.Components.ReasoningParam.input() | nil})
                 | {:service_tier, ExOpenAI.Components.ServiceTierParam.input() | nil})
                | {:text, ExOpenAI.Components.TextParam.input() | nil})
               | {:tools, list(ExOpenAI.Components.PersistedAgentToolConfigParam.input()) | nil})
              | ExOpenAI.request_option()
      @spec create_agent(opts :: [create_agent_opt()]) ::
              {:ok, ExOpenAI.Components.AgentResource.t()} | {:error, any()}
    )

    def create_agent(opts \\ []) do
      url = "/agents"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []

      optional_body_params =
        Keyword.take(opts, [
          :instructions,
          :metadata,
          :model,
          :multi_agent,
          :name,
          :reasoning,
          :service_tier,
          :text,
          :tools
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [
          :instructions,
          :metadata,
          :model,
          :multi_agent,
          :name,
          :reasoning,
          :service_tier,
          :text,
          :tools
        ]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/AgentResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent environments

    Lists OpenAI-hosted environments owned by the authenticated principal. Requires access to the prewarming beta.

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576

    * `:type` - **optional** - `ExOpenAI.Components.EnvironmentTypeParam.input()`
      The hosting type to list. Defaults to `openai_hosted`.
    """
    (
      @type list_agent_environments_opt() ::
              ((({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
                | {:after, String.t()})
               | {:type, ExOpenAI.Components.EnvironmentTypeParam.input()})
              | ExOpenAI.request_option()
      @spec list_agent_environments(opts :: [list_agent_environments_opt()]) ::
              {:ok, ExOpenAI.Components.AgentEnvironmentListResource.t()} | {:error, any()}
    )

    def list_agent_environments(opts \\ []) do
      url = "/agents/environments"
      query_params = Keyword.take(opts, [:limit, :order, :after, :type])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order, :type] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/AgentEnvironmentListResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create an agent environment

    Creates an OpenAI-hosted environment before creating a session. Requires access to the prewarming beta.

    ## Parameters

    * `environment` - **required** - `ExOpenAI.Components.CreateEnvironmentParam.input()`
      The required hosting type and its configuration.

    ## Options

    * `vault_ids` - **optional** - `list(String.t()) | nil`
      The IDs of up to 10 vaults made available to an OpenAI-hosted environment.
      Constraints: minItems: 0, maxItems: 10

    * `:Idempotency-Key` - **optional** - `String.t()`
      Deduplicates creation for 24 hours within the authenticated organization, project, and creator. Retry the same JSON parameters with the same key to retrieve the original environment in its current state. Different parameters or an incomplete hosted creation return 409. Deleted environments are not recreated. After retention expires, the key may create a new environment. Without this header, each request creates a new environment.
      Constraints: minLength: 1, maxLength: 256
    """
    (
      @type create_agent_environment_opt() ::
              ({:"Idempotency-Key", String.t()} | {:vault_ids, list(String.t()) | nil})
              | ExOpenAI.request_option()
      @spec create_agent_environment(
              environment :: ExOpenAI.Components.CreateEnvironmentParam.input(),
              opts :: [create_agent_environment_opt()]
            ) :: {:ok, ExOpenAI.Components.PublicEnvironmentResource.t()} | {:error, any()}
    )

    def create_agent_environment(environment, opts \\ []) do
      url = "/agents/environments"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [environment: environment]
      optional_body_params = Keyword.take(opts, [:vault_ids])
      body_params = body_params ++ optional_body_params

      (
        headers =
          Enum.map(Keyword.take(opts, [:"Idempotency-Key"]), fn {name, value} ->
            {Atom.to_string(name),
             if is_list(value) do
               Enum.join(value, ",")
             else
               to_string(value)
             end}
          end)

        opts = Keyword.put(opts, :request_headers, headers)
      )

      optional_params_to_drop = [:"Idempotency-Key", :vault_ids] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/PublicEnvironmentResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent environment templates

    Lists reusable environment templates without returning confidential values. See [reusing a hosted setup](https://developers.openai.com/api/docs/guides/agents-api/tools#reuse-a-hosted-plugin-setup).

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_environment_templates_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_environment_templates(opts :: [list_agent_environment_templates_opt()]) ::
              {:ok, ExOpenAI.Components.EnvironmentTemplateListResource.t()} | {:error, any()}
    )

    def list_agent_environment_templates(opts \\ []) do
      url = "/agents/environments/templates"
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/EnvironmentTemplateListResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create an agent environment template

    Creates reusable environment configuration without returning confidential setup commands or environment values. See [reusing a hosted setup](https://developers.openai.com/api/docs/guides/agents-api/tools#reuse-a-hosted-plugin-setup).

    ## Options

    * `capability_directories` - **optional** - `list(String.t()) | nil`
      Directories that contain capabilities exposed to the agent. Defaults to an empty list.
      Constraints: minItems: 0, maxItems: 16384

    * `desktop` - **optional** - `ExOpenAI.Components.DesktopParam.input() | nil`
      Desktop provisioning. Omission or null inherits the template setting, or defaults to disabled.

    * `env` - **optional** - `map() | nil`
      Environment variables made available to the agent.

    * `files` - **optional** - `list(ExOpenAI.Components.HostedEnvironmentFileParam.input()) | nil`
      Files available before the agent starts. Defaults to an empty list.
      Constraints: minItems: 0, maxItems: 50

    * `name` - **optional** - `String.t() | nil`
      An optional human-readable display name for the template.
      Constraints: minLength: 1, maxLength: 256

    * `network` - **optional** - `ExOpenAI.Components.NetworkPolicyParam.input() | nil`
      Network access policy for the environment. If omitted, the API version determines whether network access is enabled or disabled.

    * `packages` - **optional** - `ExOpenAI.Components.EnvironmentPackagesParam.input() | nil`
      Packages to install in the environment. Defaults to empty package lists.

    * `plugins` - **optional** - `list(ExOpenAI.Components.HostedPluginParam.input()) | nil`
      Plugins provided as inline ZIP archives. Defaults to an empty list.
      Constraints: minItems: 0, maxItems: 32

    * `setup_commands` - **optional** - `list(ExOpenAI.Components.SetupCommandParam.input()) | nil`
      Ordered, confidential setup commands. Command bodies are never returned.
      Constraints: minItems: 0, maxItems: 16

    * `skills` - **optional** - `list(ExOpenAI.Components.HostedSkillParam.input()) | nil`
      Skills referenced by ID or provided as inline ZIP archives. Defaults to an empty list.
      Constraints: minItems: 0, maxItems: 200
    """
    (
      @type create_agent_environment_template_opt() ::
              ((((((((({:capability_directories, list(String.t()) | nil}
                       | {:desktop, ExOpenAI.Components.DesktopParam.input() | nil})
                      | {:env, map() | nil})
                     | {:files,
                        list(ExOpenAI.Components.HostedEnvironmentFileParam.input()) | nil})
                    | {:name, String.t() | nil})
                   | {:network, ExOpenAI.Components.NetworkPolicyParam.input() | nil})
                  | {:packages, ExOpenAI.Components.EnvironmentPackagesParam.input() | nil})
                 | {:plugins, list(ExOpenAI.Components.HostedPluginParam.input()) | nil})
                | {:setup_commands, list(ExOpenAI.Components.SetupCommandParam.input()) | nil})
               | {:skills, list(ExOpenAI.Components.HostedSkillParam.input()) | nil})
              | ExOpenAI.request_option()
      @spec create_agent_environment_template(opts :: [create_agent_environment_template_opt()]) ::
              {:ok, ExOpenAI.Components.EnvironmentTemplateResource.t()} | {:error, any()}
    )

    def create_agent_environment_template(opts \\ []) do
      url = "/agents/environments/templates"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []

      optional_body_params =
        Keyword.take(opts, [
          :capability_directories,
          :desktop,
          :env,
          :files,
          :name,
          :network,
          :packages,
          :plugins,
          :setup_commands,
          :skills
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [
          :capability_directories,
          :desktop,
          :env,
          :files,
          :name,
          :network,
          :packages,
          :plugins,
          :setup_commands,
          :skills
        ]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/EnvironmentTemplateResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Delete an agent environment template

    Deletes reusable environment configuration and all confidential template inputs. See [reusing a hosted setup](https://developers.openai.com/api/docs/guides/agents-api/tools#reuse-a-hosted-plugin-setup).

    ## Parameters

    * `:environment_template_id` - **required** - `String.t()`
      The ID of the reusable environment template.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type delete_agent_environment_template_opt() :: ExOpenAI.request_option()
      @spec delete_agent_environment_template(
              environment_template_id :: String.t(),
              opts :: [delete_agent_environment_template_opt()]
            ) ::
              {:ok, ExOpenAI.Components.DeletedEnvironmentTemplateResource.t()} | {:error, any()}
    )

    def delete_agent_environment_template(environment_template_id, opts \\ []) do
      url = "/agents/environments/templates/{environment_template_id}"
      url = String.replace(url, "{environment_template_id}", to_string(environment_template_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/DeletedEnvironmentTemplateResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :delete,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve an agent environment template

    Retrieves reusable environment configuration without returning confidential values. See [reusing a hosted setup](https://developers.openai.com/api/docs/guides/agents-api/tools#reuse-a-hosted-plugin-setup).

    ## Parameters

    * `:environment_template_id` - **required** - `String.t()`
      The ID of the reusable environment template.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_environment_template_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_environment_template(
              environment_template_id :: String.t(),
              opts :: [retrieve_agent_environment_template_opt()]
            ) :: {:ok, ExOpenAI.Components.EnvironmentTemplateResource.t()} | {:error, any()}
    )

    def retrieve_agent_environment_template(environment_template_id, opts \\ []) do
      url = "/agents/environments/templates/{environment_template_id}"
      url = String.replace(url, "{environment_template_id}", to_string(environment_template_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/EnvironmentTemplateResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Update an agent environment template

    Updates reusable environment configuration without returning confidential values. See [reusing a hosted setup](https://developers.openai.com/api/docs/guides/agents-api/tools#reuse-a-hosted-plugin-setup).

    ## Parameters

    * `:environment_template_id` - **required** - `String.t()`
      The ID of the reusable environment template.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `capability_directories` - **optional** - `list(String.t()) | nil`
      Directories that expose capabilities to the agent.
      Constraints: minItems: 0, maxItems: 16384

    * `desktop` - **optional** - `ExOpenAI.Components.DesktopParam.input() | nil`
      Replacement desktop configuration, or null to disable the desktop.

    * `env` - **optional** - `map() | nil`
      Replacement confidential environment values.

    * `files` - **optional** - `list(ExOpenAI.Components.HostedEnvironmentFileParam.input()) | nil`
      Replacement file configuration materialized for each new session.
      Constraints: minItems: 0, maxItems: 50

    * `name` - **optional** - `String.t() | nil`
      A replacement human-readable display name, or `null` to clear the name.
      Constraints: minLength: 1, maxLength: 256

    * `network` - **optional** - `ExOpenAI.Components.NetworkPolicyParam.input() | nil`
      Network access available after setup completes. Omit to preserve the current policy, or pass `null` to reset to the default policy.

    * `packages` - **optional** - `ExOpenAI.Components.EnvironmentPackagesParam.input() | nil`
      Packages installed before the runtime network policy applies.

    * `plugins` - **optional** - `list(ExOpenAI.Components.HostedPluginParam.input()) | nil`
      Replacement plugin configuration installed for each new session.
      Constraints: minItems: 0, maxItems: 32

    * `setup_commands` - **optional** - `list(ExOpenAI.Components.SetupCommandParam.input()) | nil`
      Replacement confidential setup commands, never included in returned resources.
      Constraints: minItems: 0, maxItems: 16

    * `skills` - **optional** - `list(ExOpenAI.Components.HostedSkillParam.input()) | nil`
      Replacement skill configuration installed for each new session.
      Constraints: minItems: 0, maxItems: 200
    """
    (
      @type update_agent_environment_template_opt() ::
              ((((((((({:capability_directories, list(String.t()) | nil}
                       | {:desktop, ExOpenAI.Components.DesktopParam.input() | nil})
                      | {:env, map() | nil})
                     | {:files,
                        list(ExOpenAI.Components.HostedEnvironmentFileParam.input()) | nil})
                    | {:name, String.t() | nil})
                   | {:network, ExOpenAI.Components.NetworkPolicyParam.input() | nil})
                  | {:packages, ExOpenAI.Components.EnvironmentPackagesParam.input() | nil})
                 | {:plugins, list(ExOpenAI.Components.HostedPluginParam.input()) | nil})
                | {:setup_commands, list(ExOpenAI.Components.SetupCommandParam.input()) | nil})
               | {:skills, list(ExOpenAI.Components.HostedSkillParam.input()) | nil})
              | ExOpenAI.request_option()
      @spec update_agent_environment_template(
              environment_template_id :: String.t(),
              opts :: [update_agent_environment_template_opt()]
            ) :: {:ok, ExOpenAI.Components.EnvironmentTemplateResource.t()} | {:error, any()}
    )

    def update_agent_environment_template(environment_template_id, opts \\ []) do
      url = "/agents/environments/templates/{environment_template_id}"
      url = String.replace(url, "{environment_template_id}", to_string(environment_template_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []

      optional_body_params =
        Keyword.take(opts, [
          :capability_directories,
          :desktop,
          :env,
          :files,
          :name,
          :network,
          :packages,
          :plugins,
          :setup_commands,
          :skills
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [
          :capability_directories,
          :desktop,
          :env,
          :files,
          :name,
          :network,
          :packages,
          :plugins,
          :setup_commands,
          :skills
        ]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/EnvironmentTemplateResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve an agent environment

    Retrieves an execution environment's connection status and safe installed metadata. See [environment lifecycle](https://developers.openai.com/api/docs/guides/agents-api/environments/lifecycle).

    ## Parameters

    * `:environment_id` - **required** - `String.t()`
      The ID of the environment.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_environment_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_environment(
              environment_id :: String.t(),
              opts :: [retrieve_agent_environment_opt()]
            ) :: {:ok, ExOpenAI.Components.PublicEnvironmentResource.t()} | {:error, any()}
    )

    def retrieve_agent_environment(environment_id, opts \\ []) do
      url = "/agents/environments/{environment_id}"
      url = String.replace(url, "{environment_id}", to_string(environment_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/PublicEnvironmentResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent environment files

    Lists live files on a connected execution environment with optional directory filtering and opaque cursor pagination. See [environment files](https://developers.openai.com/api/docs/guides/agents-api/environments/files).

    ## Parameters

    * `:environment_id` - **required** - `String.t()`
      The ID of the environment.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:path` - **optional** - `String.t() | nil`
      Restrict the listing to this absolute workspace directory.
      Constraints: minLength: 0, maxLength: 1048576

    * `:limit` - **optional** - `integer() | nil`
      The maximum number of files to return, between 1 and 100.
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      Sort by case-sensitive path components. Defaults to descending.

    * `:page` - **optional** - `String.t()`
      The opaque token from the previous page. Keep the same path, order, and limit.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_environment_files_opt() ::
              ((({:path, String.t() | nil} | {:limit, integer() | nil})
                | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:page, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_environment_files(
              environment_id :: String.t(),
              opts :: [list_agent_environment_files_opt()]
            ) :: {:ok, ExOpenAI.Components.EnvironmentFileListResource.t()} | {:error, any()}
    )

    def list_agent_environment_files(environment_id, opts \\ []) do
      url = "/agents/environments/{environment_id}/files"
      url = String.replace(url, "{environment_id}", to_string(environment_id))
      query_params = Keyword.take(opts, [:path, :limit, :order, :page])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:limit, :order, :page, :path] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/EnvironmentFileListResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create an agent environment file

    Copies inline bytes or a Files API file into a connected execution environment. See [environment files](https://developers.openai.com/api/docs/guides/agents-api/environments/files).

    ## Parameters

    * `:environment_id` - **required** - `String.t()`
      The ID of the environment.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `data` - **optional** - `String.t()`
      The standard-base64-encoded file contents.
      Constraints: minLength: 0, maxLength: 6990508

    * `file_id` - **optional** - `String.t()`
      The ID of the uploaded file.
      Constraints: minLength: 1, maxLength: 256

    * `path` - **optional** - `String.t()`
      The absolute destination path inside `/workspace`.
      Constraints: minLength: 1, maxLength: 4096

    * `type` - **optional** - `:file_id | String.t()`
      The type of the object. Always `file_id`.
      Allowed values: `"file_id"`
      Default: `"file_id"`
    """
    (
      @type create_agent_environment_file_opt() ::
              ((({:data, String.t()} | {:file_id, String.t()}) | {:path, String.t()})
               | {:type, :file_id | String.t()})
              | ExOpenAI.request_option()
      @spec create_agent_environment_file(
              environment_id :: String.t(),
              opts :: [create_agent_environment_file_opt()]
            ) :: {:ok, ExOpenAI.Components.EnvironmentFileResource.t()} | {:error, any()}
    )

    def create_agent_environment_file(environment_id, opts \\ []) do
      url = "/agents/environments/{environment_id}/files"
      url = String.replace(url, "{environment_id}", to_string(environment_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:data, :file_id, :path, :type])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:data, :file_id, :path, :type] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/EnvironmentFileResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent sessions

    Lists managed agent sessions using ID-based pagination and the requested sort order. See [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576

    * `:agent_id` - **optional** - `String.t()`
      Only return sessions whose root agent has this ID. Omit to return sessions for all agents.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_sessions_opt() ::
              ((({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
                | {:after, String.t()})
               | {:agent_id, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_sessions(opts :: [list_agent_sessions_opt()]) ::
              {:ok, ExOpenAI.Components.SessionListResource.t()} | {:error, any()}
    )

    def list_agent_sessions(opts \\ []) do
      url = "/agents/sessions"
      query_params = Keyword.take(opts, [:limit, :order, :after, :agent_id])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:after, :agent_id, :limit, :order] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create an agent session

    Creates a managed agent session, optionally submits initial input, and returns the session or streams its events when stream is true. See [running sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions).

    ## Options

    * `agent` - **optional** - `ExOpenAI.Components.SessionAgentConfigParam.input()`
      Agent configuration. With `agent_id`, supplied fields override the saved agent for this session. Without `agent_id`, `model` is required.

    * `agent_id` - **optional** - `String.t()`
      The ID of a saved reusable agent. Omit `agent` to use its configuration unchanged.
      Constraints: minLength: 0, maxLength: 64

    * `environment` - **optional** - `ExOpenAI.Components.EnvironmentParam.input()`
      An inline execution environment or a reference to an environment template.

    * `input` - **optional** - `ExOpenAI.Components.CreateSessionInputParam.input() | nil`
      Initial input to submit when the session is created. A string is shorthand for a single user message. Required when `environment.type` is `none`, or when `stream` is `true` for an environment that is not `self_hosted`; optional for self-hosted and non-streaming execution environments.

    * `metadata` - **optional** - `map() | nil`
      Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters. Omission or null defaults to an empty map.

    * `spend_control` - **optional** - `ExOpenAI.Components.SessionSpendControlParam.input() | nil`
      Optional spending limit in USD cents. Omission or null creates an unlimited session.

    * `stream` - **optional** - `boolean()`
      Whether to stream session events as server-sent events. Defaults to `false`.
      Default: `false`

    * `vault_ids` - **optional** - `list(String.t()) | nil`
      The IDs of vaults made available to the session.
      Constraints: minItems: 0, maxItems: 16384
    """
    (
      @type create_agent_session_opt() ::
              ((((((({:agent, ExOpenAI.Components.SessionAgentConfigParam.input()}
                     | {:agent_id, String.t()})
                    | {:environment, ExOpenAI.Components.EnvironmentParam.input()})
                   | {:input, ExOpenAI.Components.CreateSessionInputParam.input() | nil})
                  | {:metadata, map() | nil})
                 | {:spend_control, ExOpenAI.Components.SessionSpendControlParam.input() | nil})
                | {:stream, boolean()})
               | {:vault_ids, list(String.t()) | nil})
              | ExOpenAI.request_option()
      @spec create_agent_session(opts :: [create_agent_session_opt()]) ::
              {:ok, ExOpenAI.Components.SessionResource.t() | reference()} | {:error, any()}
    )

    def create_agent_session(opts \\ []) do
      url = "/agents/sessions"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []

      optional_body_params =
        Keyword.take(opts, [
          :agent,
          :agent_id,
          :environment,
          :input,
          :metadata,
          :spend_control,
          :stream,
          :vault_ids
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:agent, :agent_id, :environment, :input, :metadata, :spend_control, :stream, :vault_ids]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response =
        if Keyword.get(opts, :stream, false) do
          fn response ->
            ExOpenAI.Codegen.ResponseConverter.convert_response(
              response,
              %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionEvent"}
            )
          end
        else
          fn response ->
            ExOpenAI.Codegen.ResponseConverter.convert_response(
              response,
              %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionResource"}
            )
          end
        end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Delete an agent session

    Removes a managed agent session from the public API and returns a deletion confirmation. If backend execution has ended, deletion can cancel a still-open public turn and abandon unpublished outputs. Running execution must be cancelled first. Physical cleanup may continue asynchronously. See [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type delete_agent_session_opt() :: ExOpenAI.request_option()
      @spec delete_agent_session(session_id :: String.t(), opts :: [delete_agent_session_opt()]) ::
              {:ok, ExOpenAI.Components.DeletedSessionResource.t()} | {:error, any()}
    )

    def delete_agent_session(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/DeletedSessionResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :delete,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve an agent session

    Retrieves the current state of a managed agent session. See [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_session_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_session(
              session_id :: String.t(),
              opts :: [retrieve_agent_session_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionResource.t()} | {:error, any()}
    )

    def retrieve_agent_session(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Update an agent session

    Updates session metadata, model, reasoning effort, or service tier. Model settings apply to subsequent turns. Omitted fields are unchanged. See [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `agent` - **optional** - `ExOpenAI.Components.UpdateSessionAgentParam.input()`
      Model settings for subsequent turns. Omitted fields stay unchanged.

    * `metadata` - **optional** - `map() | nil`
      Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it. Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters.

    * `spend_control` - **optional** - `ExOpenAI.Components.SessionSpendControlParam.input() | nil`
      Omit to retain the limit; null or a null limit removes it without resetting spend.
    """
    (
      @type update_agent_session_opt() ::
              (({:agent, ExOpenAI.Components.UpdateSessionAgentParam.input()}
                | {:metadata, map() | nil})
               | {:spend_control, ExOpenAI.Components.SessionSpendControlParam.input() | nil})
              | ExOpenAI.request_option()
      @spec update_agent_session(session_id :: String.t(), opts :: [update_agent_session_opt()]) ::
              {:ok, ExOpenAI.Components.SessionResource.t()} | {:error, any()}
    )

    def update_agent_session(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:agent, :metadata, :spend_control])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:agent, :metadata, :spend_control] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent session artifacts

    Lists immutable artifacts published by completed hosted session turns. See [session artifacts](https://developers.openai.com/api/docs/guides/agents-api/environments/files#openai-hosted-artifacts).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576

    * `:environment_id` - **optional** - `String.t() | nil`
      Restrict the listing to artifacts produced by this environment.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_artifacts_opt() ::
              ((({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
                | {:after, String.t()})
               | {:environment_id, String.t() | nil})
              | ExOpenAI.request_option()
      @spec list_agent_session_artifacts(
              session_id :: String.t(),
              opts :: [list_agent_session_artifacts_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionArtifactListResource.t()} | {:error, any()}
    )

    def list_agent_session_artifacts(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/artifacts"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [:limit, :order, :after, :environment_id])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:after, :environment_id, :limit, :order] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/SessionArtifactListResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Delete an agent session artifact

    Deletes an immutable session artifact without deleting its live environment file or original Files API object. See [session artifacts](https://developers.openai.com/api/docs/guides/agents-api/environments/files#openai-hosted-artifacts).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session that owns the artifact.
      Constraints: minLength: 0, maxLength: 1048576

    * `:artifact_id` - **required** - `String.t()`
      The immutable session artifact ID.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type delete_agent_session_artifact_opt() :: ExOpenAI.request_option()
      @spec delete_agent_session_artifact(
              artifact_id :: String.t(),
              session_id :: String.t(),
              opts :: [delete_agent_session_artifact_opt()]
            ) :: {:ok, ExOpenAI.Components.DeletedSessionArtifactResource.t()} | {:error, any()}
    )

    def delete_agent_session_artifact(artifact_id, session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/artifacts/{artifact_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{artifact_id}", to_string(artifact_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/DeletedSessionArtifactResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :delete,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve an agent session artifact

    Retrieves immutable metadata for one durable session artifact. See [session artifacts](https://developers.openai.com/api/docs/guides/agents-api/environments/files#openai-hosted-artifacts).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session that owns the artifact.
      Constraints: minLength: 0, maxLength: 1048576

    * `:artifact_id` - **required** - `String.t()`
      The immutable session artifact ID.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_session_artifact_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_session_artifact(
              artifact_id :: String.t(),
              session_id :: String.t(),
              opts :: [retrieve_agent_session_artifact_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionArtifactResource.t()} | {:error, any()}
    )

    def retrieve_agent_session_artifact(artifact_id, session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/artifacts/{artifact_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{artifact_id}", to_string(artifact_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionArtifactResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve agent session artifact content

    Downloads immutable session artifact bytes after the execution environment expires. See [session artifacts](https://developers.openai.com/api/docs/guides/agents-api/environments/files#openai-hosted-artifacts).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session that owns the artifact.
      Constraints: minLength: 0, maxLength: 1048576

    * `:artifact_id` - **required** - `String.t()`
      The immutable session artifact ID.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_session_artifact_content_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_session_artifact_content(
              artifact_id :: String.t(),
              session_id :: String.t(),
              opts :: [retrieve_agent_session_artifact_content_opt()]
            ) :: {:ok, binary()} | {:error, any()}
    )

    def retrieve_agent_session_artifact_content(artifact_id, session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/artifacts/{artifact_id}/content"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{artifact_id}", to_string(artifact_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      opts = Keyword.put(opts, :response_mode, :raw)
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{type: "string", format: "binary"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Stream agent session events

    Streams live events for an agent session. See [session events](https://developers.openai.com/api/docs/guides/agents-api/sessions/events).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `stream` - **optional** - `boolean()`
      Deliver typed SSE events to `stream_to`. Supply any request format options needed to select SSE. Defaults to `false`.
    """
    (
      @type list_agent_session_events_opt() :: {:stream, boolean()} | ExOpenAI.request_option()
      @spec list_agent_session_events(
              session_id :: String.t(),
              opts :: [list_agent_session_events_opt()]
            ) :: {:ok, term() | reference()} | {:error, any()}
    )

    def list_agent_session_events(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/events"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response =
        if Keyword.get(opts, :stream, false) do
          fn response ->
            ExOpenAI.Codegen.ResponseConverter.convert_response(
              response,
              %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionEvent"}
            )
          end
        else
          fn response -> ExOpenAI.Codegen.ResponseConverter.convert_response(response, nil) end
        end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Create agent session input events

    Submits message, cancellation, tool-result, or computer-use approval-response events to a managed agent session. Cancellation can recover a still-open turn whose backend execution has ended by marking it cancelled and abandoning unpublished outputs. Saved results, published files, and existing terminal outcomes are preserved. HTTP 202 confirms acceptance, not durable completion. See [session events](https://developers.openai.com/api/docs/guides/agents-api/sessions/events).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `events` - **optional** - `list(ExOpenAI.Components.SessionInputParam.input())`
      The input events to submit to the session.
      Constraints: minItems: 0, maxItems: 16384

    * `:Idempotency-Key` - **optional** - `String.t()`
      An optional client-generated key that makes retries of submitted messages idempotent.
      Constraints: minLength: 1, maxLength: 256
    """
    (
      @type create_agent_session_events_opt() ::
              ({:"Idempotency-Key", String.t()}
               | {:events, list(ExOpenAI.Components.SessionInputParam.input())})
              | ExOpenAI.request_option()
      @spec create_agent_session_events(
              session_id :: String.t(),
              opts :: [create_agent_session_events_opt()]
            ) :: {:ok, term()} | {:error, any()}
    )

    def create_agent_session_events(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/events"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:events])
      body_params = body_params ++ optional_body_params

      (
        headers =
          Enum.map(Keyword.take(opts, [:"Idempotency-Key"]), fn {name, value} ->
            {Atom.to_string(name),
             if is_list(value) do
               Enum.join(value, ",")
             else
               to_string(value)
             end}
          end)

        opts = Keyword.put(opts, :request_headers, headers)
      )

      optional_params_to_drop = [:"Idempotency-Key", :events] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(response, nil)
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent session items

    Lists items produced by the session's root agent, including its interactions with subagents. Each subagent has its own item history. See [inspecting agent output](https://developers.openai.com/api/docs/guides/agents-api/observability).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_items_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_items(
              session_id :: String.t(),
              opts :: [list_agent_session_items_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionItemListResource.t()} | {:error, any()}
    )

    def list_agent_session_items(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/items"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionItemListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List session subagents

    Lists subagents in a session, including nested and closed subagents. See [subagent workflows](https://developers.openai.com/api/docs/guides/agents-api/multi-agent).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_subagents_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_subagents(
              session_id :: String.t(),
              opts :: [list_agent_session_subagents_opt()]
            ) ::
              {:ok,
               %{
                 required(:data) => list(ExOpenAI.Components.SubagentResource.t()),
                 required(:first_id) => String.t() | nil,
                 required(:has_more) => boolean(),
                 required(:last_id) => String.t() | nil,
                 required(:object) => :list
               }}
              | {:error, any()}
    )

    def list_agent_session_subagents(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/subagents"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            type: "object",
            properties: %{
              "data" => %ExOpenAI.Codegen.DocsParser.Schema{
                type: "array",
                items: %ExOpenAI.Codegen.DocsParser.Schema{
                  ref: "#/components/schemas/SubagentResource"
                }
              },
              "first_id" => %ExOpenAI.Codegen.DocsParser.Schema{type: "string", nullable: true},
              "has_more" => %ExOpenAI.Codegen.DocsParser.Schema{type: "boolean"},
              "last_id" => %ExOpenAI.Codegen.DocsParser.Schema{type: "string", nullable: true},
              "object" => %ExOpenAI.Codegen.DocsParser.Schema{type: "string", enum: ["list"]}
            },
            required: ["object", "data", "first_id", "last_id", "has_more"],
            additional_properties: false
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve a session subagent

    Retrieves a subagent belonging to this session. See [subagent workflows](https://developers.openai.com/api/docs/guides/agents-api/multi-agent).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    * `:subagent_id` - **required** - `String.t()`
      The ID of the subagent in this session.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_session_subagent_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_session_subagent(
              session_id :: String.t(),
              subagent_id :: String.t(),
              opts :: [retrieve_agent_session_subagent_opt()]
            ) :: {:ok, ExOpenAI.Components.SubagentResource.t()} | {:error, any()}
    )

    def retrieve_agent_session_subagent(session_id, subagent_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/subagents/{subagent_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{subagent_id}", to_string(subagent_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SubagentResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List subagent items

    Lists this subagent's own items across all of its turns. See [subagent workflows](https://developers.openai.com/api/docs/guides/agents-api/multi-agent).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    * `:subagent_id` - **required** - `String.t()`
      The ID of the subagent in this session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_subagent_items_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_subagent_items(
              session_id :: String.t(),
              subagent_id :: String.t(),
              opts :: [list_agent_session_subagent_items_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionItemListResource.t()} | {:error, any()}
    )

    def list_agent_session_subagent_items(session_id, subagent_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/subagents/{subagent_id}/items"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{subagent_id}", to_string(subagent_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionItemListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List subagent turns

    Lists all turns of this subagent, including turns after a resume. See [subagent workflows](https://developers.openai.com/api/docs/guides/agents-api/multi-agent).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    * `:subagent_id` - **required** - `String.t()`
      The ID of the subagent in this session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_subagent_turns_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_subagent_turns(
              session_id :: String.t(),
              subagent_id :: String.t(),
              opts :: [list_agent_session_subagent_turns_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionTurnListResource.t()} | {:error, any()}
    )

    def list_agent_session_subagent_turns(session_id, subagent_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/subagents/{subagent_id}/turns"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{subagent_id}", to_string(subagent_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionTurnListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve a subagent turn

    Retrieves a turn belonging to this subagent. See [subagent workflows](https://developers.openai.com/api/docs/guides/agents-api/multi-agent).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    * `:subagent_id` - **required** - `String.t()`
      The ID of the subagent in this session.
      Constraints: minLength: 0, maxLength: 1048576

    * `:turn_id` - **required** - `String.t()`
      The ID of a turn belonging to this subagent.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_session_subagent_turn_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_session_subagent_turn(
              session_id :: String.t(),
              subagent_id :: String.t(),
              turn_id :: String.t(),
              opts :: [retrieve_agent_session_subagent_turn_opt()]
            ) :: {:ok, ExOpenAI.Components.TurnResource.t()} | {:error, any()}
    )

    def retrieve_agent_session_subagent_turn(session_id, subagent_id, turn_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/subagents/{subagent_id}/turns/{turn_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{subagent_id}", to_string(subagent_id))
      url = String.replace(url, "{turn_id}", to_string(turn_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/TurnResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List subagent turn items

    Lists items belonging to one turn of this subagent. See [subagent workflows](https://developers.openai.com/api/docs/guides/agents-api/multi-agent).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    * `:subagent_id` - **required** - `String.t()`
      The ID of the subagent in this session.
      Constraints: minLength: 0, maxLength: 1048576

    * `:turn_id` - **required** - `String.t()`
      The ID of a turn belonging to this subagent.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_subagent_turn_items_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_subagent_turn_items(
              session_id :: String.t(),
              subagent_id :: String.t(),
              turn_id :: String.t(),
              opts :: [list_agent_session_subagent_turn_items_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionItemListResource.t()} | {:error, any()}
    )

    def list_agent_session_subagent_turn_items(session_id, subagent_id, turn_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/subagents/{subagent_id}/turns/{turn_id}/items"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{subagent_id}", to_string(subagent_id))
      url = String.replace(url, "{turn_id}", to_string(turn_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionItemListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent session traces

    Lists published root-turn traces as OTLP JSON, ordered by turn creation time and ID. Unpublished traces are skipped. Each page returns data available when read; it does not wait for late traces. Trace reads and the JSON response are limited to 16 MiB per request. If the limit is exceeded, request fewer traces.

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_traces_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_traces(
              session_id :: String.t(),
              opts :: [list_agent_session_traces_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionTraceListResource.t()} | {:error, any()}
    )

    def list_agent_session_traces(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/traces"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/SessionTraceListResource"
          }
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent session turns

    Lists turns by creation time and turn ID. The after cursor is exclusive in the selected order. See [session turns](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage#inspect-session-turns).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_turns_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_turns(
              session_id :: String.t(),
              opts :: [list_agent_session_turns_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionTurnListResource.t()} | {:error, any()}
    )

    def list_agent_session_turns(session_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/turns"
      url = String.replace(url, "{session_id}", to_string(session_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionTurnListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve an agent session turn

    Retrieves a turn's current status, timestamps, usage, and error. Returns 404 if the turn does not belong to the session. See [session turns](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage#inspect-session-turns).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session that owns the turn.
      Constraints: minLength: 0, maxLength: 1048576

    * `:turn_id` - **required** - `String.t()`
      The ID of the turn.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_session_turn_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent_session_turn(
              session_id :: String.t(),
              turn_id :: String.t(),
              opts :: [retrieve_agent_session_turn_opt()]
            ) :: {:ok, ExOpenAI.Components.TurnResource.t()} | {:error, any()}
    )

    def retrieve_agent_session_turn(session_id, turn_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/turns/{turn_id}"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{turn_id}", to_string(turn_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/TurnResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    List agent session turn items

    Lists items belonging to one root-agent turn, including its interactions with subagents. See [inspecting agent output](https://developers.openai.com/api/docs/guides/agents-api/observability).

    ## Parameters

    * `:session_id` - **required** - `String.t()`
      The ID of the session that owns the turn.
      Constraints: minLength: 0, maxLength: 1048576

    * `:turn_id` - **required** - `String.t()`
      The ID of the turn.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `:limit` - **optional** - `integer()`
      The maximum number of resources to return, between 1 and 100. Defaults to 20.
      Default: `20`
      Format: `int64`
      Constraints: minimum: 1, maximum: 100

    * `:order` - **optional** - `ExOpenAI.Components.ListOrderParam.input()`
      The order in which resources are returned. Defaults to `desc`.
      Default: `"desc"`

    * `:after` - **optional** - `String.t()`
      Return resources after this resource ID in the selected order.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type list_agent_session_turn_items_opt() ::
              (({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
               | {:after, String.t()})
              | ExOpenAI.request_option()
      @spec list_agent_session_turn_items(
              session_id :: String.t(),
              turn_id :: String.t(),
              opts :: [list_agent_session_turn_items_opt()]
            ) :: {:ok, ExOpenAI.Components.SessionItemListResource.t()} | {:error, any()}
    )

    def list_agent_session_turn_items(session_id, turn_id, opts \\ []) do
      url = "/agents/sessions/{session_id}/turns/{turn_id}/items"
      url = String.replace(url, "{session_id}", to_string(session_id))
      url = String.replace(url, "{turn_id}", to_string(turn_id))
      query_params = Keyword.take(opts, [:limit, :order, :after])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/SessionItemListResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Delete an agent

    Deletes a reusable agent. See [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).

    ## Parameters

    * `:agent_id` - **required** - `String.t()`
      The ID of the reusable agent.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type delete_agent_opt() :: ExOpenAI.request_option()
      @spec delete_agent(agent_id :: String.t(), opts :: [delete_agent_opt()]) ::
              {:ok, ExOpenAI.Components.DeletedAgentResource.t()} | {:error, any()}
    )

    def delete_agent(agent_id, opts \\ []) do
      url = "/agents/{agent_id}"
      url = String.replace(url, "{agent_id}", to_string(agent_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/DeletedAgentResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :delete,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Retrieve an agent

    Retrieves a reusable agent by ID. See [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).

    ## Parameters

    * `:agent_id` - **required** - `String.t()`
      The ID of the reusable agent.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_agent_opt() :: ExOpenAI.request_option()
      @spec retrieve_agent(agent_id :: String.t(), opts :: [retrieve_agent_opt()]) ::
              {:ok, ExOpenAI.Components.AgentResource.t()} | {:error, any()}
    )

    def retrieve_agent(agent_id, opts \\ []) do
      url = "/agents/{agent_id}"
      url = String.replace(url, "{agent_id}", to_string(agent_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/AgentResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :get,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )

  (
    @doc """
    Update an agent

    Updates a reusable agent. See [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).

    ## Parameters

    * `:agent_id` - **required** - `String.t()`
      The ID of the reusable agent.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `instructions` - **optional** - `String.t() | nil`
      Additional instructions appended to the agent's default base instructions. Omit to leave unchanged.
      Constraints: minLength: 0, maxLength: 1048576

    * `metadata` - **optional** - `map() | nil`
      Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it. Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters.

    * `model` - **optional** - `String.t()`
      The model to use for the agent. The requested model name is preserved.
      Constraints: minLength: 0, maxLength: 1048576

    * `multi_agent` - **optional** - `ExOpenAI.Components.MultiAgentConfigCurrentParam.input() | nil`
      Configuration for creating and coordinating subagents.

    * `name` - **optional** - `String.t() | nil`
      A replacement name. Omit to leave unchanged, or pass null to clear it.
      Constraints: minLength: 0, maxLength: 128

    * `reasoning` - **optional** - `ExOpenAI.Components.ReasoningParam.input() | nil`
      Configuration for model reasoning. Omit to keep the current settings; pass `null` to reset to the model's default effort.

    * `service_tier` - **optional** - `ExOpenAI.Components.ServiceTierParam.input() | nil`
      The service tier used for model requests.

    * `text` - **optional** - `ExOpenAI.Components.TextParam.input() | nil`
      Configuration for text generated by the agent.

    * `tools` - **optional** - `list(ExOpenAI.Components.PersistedAgentToolConfigParam.input()) | nil`
      Replaces the tool list. Omit to leave it unchanged, or pass null to clear it. The replacement must fit within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
      Constraints: minItems: 0, maxItems: 2000
    """
    (
      @type update_agent_opt() ::
              (((((((({:instructions, String.t() | nil} | {:metadata, map() | nil})
                     | {:model, String.t()})
                    | {:multi_agent,
                       ExOpenAI.Components.MultiAgentConfigCurrentParam.input() | nil})
                   | {:name, String.t() | nil})
                  | {:reasoning, ExOpenAI.Components.ReasoningParam.input() | nil})
                 | {:service_tier, ExOpenAI.Components.ServiceTierParam.input() | nil})
                | {:text, ExOpenAI.Components.TextParam.input() | nil})
               | {:tools, list(ExOpenAI.Components.PersistedAgentToolConfigParam.input()) | nil})
              | ExOpenAI.request_option()
      @spec update_agent(agent_id :: String.t(), opts :: [update_agent_opt()]) ::
              {:ok, ExOpenAI.Components.AgentResource.t()} | {:error, any()}
    )

    def update_agent(agent_id, opts \\ []) do
      url = "/agents/{agent_id}"
      url = String.replace(url, "{agent_id}", to_string(agent_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []

      optional_body_params =
        Keyword.take(opts, [
          :instructions,
          :metadata,
          :model,
          :multi_agent,
          :name,
          :reasoning,
          :service_tier,
          :text,
          :tools
        ])

      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [
          :instructions,
          :metadata,
          :model,
          :multi_agent,
          :name,
          :reasoning,
          :service_tier,
          :text,
          :tools
        ]
        |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/AgentResource"}
        )
      end

      nil

      ExOpenAI.Config.http_client().api_call(
        :post,
        url,
        body_params,
        :"application/json",
        opts,
        convert_response
      )
    end
  )
end
