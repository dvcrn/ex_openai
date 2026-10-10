defmodule ExOpenAI.Vaults do
  @moduledoc """
  Functions for the OpenAI vaults API.
  """
  (
    @doc """
    List vaults

    Lists vaults using ID-based pagination. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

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

    * `:metadata` - **optional** - `map()`
      Exact string matches supplied as `metadata[key]=value`. All supplied pairs must match. Up to 16 pairs, with keys from 1 to 64 characters and values up to 512 characters. Filtering is eventually consistent; metadata changes may take time to appear.

    * `:status` - **optional** - `ExOpenAI.Components.VaultStatusFilterParam.input()`
      Filter by one status or a list, such as `status=active` or `status[]=active&status[]=archived`. Both statuses are included by default.
    """
    (
      @type list_vaults_opt() ::
              (((({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
                 | {:after, String.t()})
                | {:metadata, map()})
               | {:status, ExOpenAI.Components.VaultStatusFilterParam.input()})
              | ExOpenAI.request_option()
      @spec list_vaults(opts :: [list_vaults_opt()]) ::
              {:ok, ExOpenAI.Components.VaultListResource.t()} | {:error, any()}
    )

    def list_vaults(opts \\ []) do
      url = "/vaults"
      query_params = Keyword.take(opts, [:limit, :order, :after, :metadata, :status])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:after, :limit, :metadata, :order, :status] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/VaultListResource"}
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
    Create a vault

    Creates a vault for the current project. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Options

    * `metadata` - **optional** - `map() | nil`
      Key-value pairs to associate with the vault, such as an application or team identifier.

    * `name` - **optional** - `String.t()`
      The name is trimmed before storage. It must contain 1 to 256 UTF-8 bytes after trimming.
      Constraints: minLength: 1, maxLength: 1048576
    """
    (
      @type create_vault_opt() ::
              ({:metadata, map() | nil} | {:name, String.t()}) | ExOpenAI.request_option()
      @spec create_vault(opts :: [create_vault_opt()]) ::
              {:ok, ExOpenAI.Components.VaultResource.t()} | {:error, any()}
    )

    def create_vault(opts \\ []) do
      url = "/vaults"
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:metadata, :name])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:metadata, :name] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/VaultResource"}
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
    Delete a vault

    Deletes a vault and all its credentials. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type delete_vault_opt() :: ExOpenAI.request_option()
      @spec delete_vault(vault_id :: String.t(), opts :: [delete_vault_opt()]) ::
              {:ok, ExOpenAI.Components.DeletedVaultResource.t()} | {:error, any()}
    )

    def delete_vault(vault_id, opts \\ []) do
      url = "/vaults/{vault_id}"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/DeletedVaultResource"}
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
    Retrieve a vault

    Retrieves a vault by its ID. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_vault_opt() :: ExOpenAI.request_option()
      @spec retrieve_vault(vault_id :: String.t(), opts :: [retrieve_vault_opt()]) ::
              {:ok, ExOpenAI.Components.VaultResource.t()} | {:error, any()}
    )

    def retrieve_vault(vault_id, opts \\ []) do
      url = "/vaults/{vault_id}"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/VaultResource"}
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
    Update a vault

    Updates the name or metadata of an active vault. Omitted fields remain unchanged. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `metadata` - **optional** - `map()`
      Replaces all metadata. Omit to leave unchanged, or pass {} to clear it. Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters.

    * `name` - **optional** - `String.t() | nil`
      A replacement name. Omit to leave unchanged, or pass null to clear it. The name is trimmed before storage. It must contain 1 to 256 UTF-8 bytes after trimming.
      Constraints: minLength: 1, maxLength: 1048576
    """
    (
      @type update_vault_opt() ::
              ({:metadata, map()} | {:name, String.t() | nil}) | ExOpenAI.request_option()
      @spec update_vault(vault_id :: String.t(), opts :: [update_vault_opt()]) ::
              {:ok, ExOpenAI.Components.VaultResource.t()} | {:error, any()}
    )

    def update_vault(vault_id, opts \\ []) do
      url = "/vaults/{vault_id}"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:metadata, :name])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:metadata, :name] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/VaultResource"}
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
    List vault credentials

    Lists a vault's credentials using ID-based pagination without returning secret values. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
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

    * `:metadata` - **optional** - `map()`
      Exact string matches supplied as `metadata[key]=value`. All supplied pairs must match. Up to 16 pairs, with keys from 1 to 64 characters and values up to 512 characters. Filtering is eventually consistent; metadata changes may take time to appear.

    * `:status` - **optional** - `ExOpenAI.Components.VaultStatusFilterParam.input()`
      Filter by one status or a list, such as `status=active` or `status[]=active&status[]=archived`. Both statuses are included by default.
    """
    (
      @type list_vault_credentials_opt() ::
              (((({:limit, integer()} | {:order, ExOpenAI.Components.ListOrderParam.input()})
                 | {:after, String.t()})
                | {:metadata, map()})
               | {:status, ExOpenAI.Components.VaultStatusFilterParam.input()})
              | ExOpenAI.request_option()
      @spec list_vault_credentials(vault_id :: String.t(), opts :: [list_vault_credentials_opt()]) ::
              {:ok, ExOpenAI.Components.VaultCredentialListResource.t()} | {:error, any()}
    )

    def list_vault_credentials(vault_id, opts \\ []) do
      url = "/vaults/{vault_id}/credentials"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
      query_params = Keyword.take(opts, [:limit, :order, :after, :metadata, :status])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:after, :limit, :metadata, :order, :status] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{
            ref: "#/components/schemas/VaultCredentialListResource"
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
    Create a vault credential

    Creates a vault credential. Secret values are write-only and are never returned. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `auth` - **optional** - `ExOpenAI.Components.CreateVaultCredentialAuthParam.input()`
      The authentication method and write-only secret values to store.

    * `metadata` - **optional** - `map()`
      Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters. Defaults to an empty map.

    * `name` - **optional** - `String.t()`
      The name is trimmed before storage. It must contain 1 to 256 UTF-8 bytes after trimming.
      Constraints: minLength: 1, maxLength: 1048576
    """
    (
      @type create_vault_credential_opt() ::
              (({:auth, ExOpenAI.Components.CreateVaultCredentialAuthParam.input()}
                | {:metadata, map()})
               | {:name, String.t()})
              | ExOpenAI.request_option()
      @spec create_vault_credential(
              vault_id :: String.t(),
              opts :: [create_vault_credential_opt()]
            ) :: {:ok, ExOpenAI.Components.VaultCredentialResource.t()} | {:error, any()}
    )

    def create_vault_credential(vault_id, opts \\ []) do
      url = "/vaults/{vault_id}/credentials"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:auth, :metadata, :name])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:auth, :metadata, :name] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/VaultCredentialResource"}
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
    Delete a vault credential

    Deletes a vault credential. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
      Constraints: minLength: 0, maxLength: 1048576

    * `:credential_id` - **required** - `String.t()`
      The ID of the vault credential.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type delete_vault_credential_opt() :: ExOpenAI.request_option()
      @spec delete_vault_credential(
              credential_id :: String.t(),
              vault_id :: String.t(),
              opts :: [delete_vault_credential_opt()]
            ) :: {:ok, ExOpenAI.Components.DeletedVaultCredentialResource.t()} | {:error, any()}
    )

    def delete_vault_credential(credential_id, vault_id, opts \\ []) do
      url = "/vaults/{vault_id}/credentials/{credential_id}"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
      url = String.replace(url, "{credential_id}", to_string(credential_id))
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
            ref: "#/components/schemas/DeletedVaultCredentialResource"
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
    Retrieve a vault credential

    Retrieves vault credential metadata without returning secret values. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
      Constraints: minLength: 0, maxLength: 1048576

    * `:credential_id` - **required** - `String.t()`
      The ID of the vault credential.
      Constraints: minLength: 0, maxLength: 1048576
    """
    (
      @type retrieve_vault_credential_opt() :: ExOpenAI.request_option()
      @spec retrieve_vault_credential(
              credential_id :: String.t(),
              vault_id :: String.t(),
              opts :: [retrieve_vault_credential_opt()]
            ) :: {:ok, ExOpenAI.Components.VaultCredentialResource.t()} | {:error, any()}
    )

    def retrieve_vault_credential(credential_id, vault_id, opts \\ []) do
      url = "/vaults/{vault_id}/credentials/{credential_id}"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
      url = String.replace(url, "{credential_id}", to_string(credential_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/VaultCredentialResource"}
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
    Update a vault credential

    Updates credential metadata or rotates its write-only secret. See [vaults](https://developers.openai.com/api/docs/guides/agents-api/tools/vaults).

    ## Parameters

    * `:vault_id` - **required** - `String.t()`
      The ID of the vault.
      Constraints: minLength: 0, maxLength: 1048576

    * `:credential_id` - **required** - `String.t()`
      The ID of the vault credential.
      Constraints: minLength: 0, maxLength: 1048576

    ## Options

    * `auth` - **optional** - `ExOpenAI.Components.RotateVaultCredentialAuthParam.input()`
      Replacement values for the credential's existing authentication method.

    * `metadata` - **optional** - `map()`
      Replaces all metadata. Omit to preserve it, or pass {} to clear it. Up to 16 string key-value pairs, with keys up to 64 and values up to 512 characters.
    """
    (
      @type rotate_vault_credential_opt() ::
              ({:auth, ExOpenAI.Components.RotateVaultCredentialAuthParam.input()}
               | {:metadata, map()})
              | ExOpenAI.request_option()
      @spec rotate_vault_credential(
              credential_id :: String.t(),
              vault_id :: String.t(),
              opts :: [rotate_vault_credential_opt()]
            ) :: {:ok, ExOpenAI.Components.VaultCredentialResource.t()} | {:error, any()}
    )

    def rotate_vault_credential(credential_id, vault_id, opts \\ []) do
      url = "/vaults/{vault_id}/credentials/{credential_id}"
      url = String.replace(url, "{vault_id}", to_string(vault_id))
      url = String.replace(url, "{credential_id}", to_string(credential_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:auth, :metadata])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:auth, :metadata] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/VaultCredentialResource"}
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
