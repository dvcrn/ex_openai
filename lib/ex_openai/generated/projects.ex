defmodule ExOpenAI.Projects do
  @moduledoc """
  Functions for the OpenAI projects API.
  """
  (
    @doc """
    List project group role assignments

    Lists the project roles assigned to a group within a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to inspect.

    * `:group_id` - **required** - `String.t()`
      The ID of the group to inspect.

    ## Options

    * `:limit` - **optional** - `integer()`
      A limit on the number of project role assignments to return.
      Constraints: minimum: 0, maximum: 1000

    * `:after` - **optional** - `String.t()`
      Cursor for pagination. Provide the value from the previous response's `next` field to continue listing project roles.

    * `:order` - **optional** - `:asc | :desc | String.t()`
      Sort order for the returned project roles.
      Allowed values: `"asc"`, `"desc"`
    """
    (
      @type list_project_group_role_assignments_opt() ::
              (({:limit, integer()} | {:after, String.t()})
               | {:order, (:asc | :desc) | String.t()})
              | ExOpenAI.request_option()
      @spec list_project_group_role_assignments(
              group_id :: String.t(),
              project_id :: String.t(),
              opts :: [list_project_group_role_assignments_opt()]
            ) :: {:ok, ExOpenAI.Components.RoleListResource.t()} | {:error, any()}
    )

    def list_project_group_role_assignments(group_id, project_id, opts \\ []) do
      url = "/projects/{project_id}/groups/{group_id}/roles"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{group_id}", to_string(group_id))
      query_params = Keyword.take(opts, [:limit, :after, :order])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/RoleListResource"}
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
    Assign project role to group

    Assigns a project role to a group within a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to update.

    * `:group_id` - **required** - `String.t()`
      The ID of the group that should receive the project role.

    * `role_id` - **required** - `String.t()`
      Identifier of the role to assign.
    """
    (
      @type assign_project_group_role_opt() :: ExOpenAI.request_option()
      @spec assign_project_group_role(
              group_id :: String.t(),
              project_id :: String.t(),
              role_id :: String.t(),
              opts :: [assign_project_group_role_opt()]
            ) :: {:ok, ExOpenAI.Components.GroupRoleAssignment.t()} | {:error, any()}
    )

    def assign_project_group_role(group_id, project_id, role_id, opts \\ []) do
      url = "/projects/{project_id}/groups/{group_id}/roles"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{group_id}", to_string(group_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [role_id: role_id]
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/GroupRoleAssignment"}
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
    Unassign project role from group

    Unassigns a project role from a group within a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to modify.

    * `:group_id` - **required** - `String.t()`
      The ID of the group whose project role assignment should be removed.

    * `:role_id` - **required** - `String.t()`
      The ID of the project role to remove from the group.
    """
    (
      @type unassign_project_group_role_opt() :: ExOpenAI.request_option()
      @spec unassign_project_group_role(
              group_id :: String.t(),
              project_id :: String.t(),
              role_id :: String.t(),
              opts :: [unassign_project_group_role_opt()]
            ) :: {:ok, ExOpenAI.Components.DeletedRoleAssignmentResource.t()} | {:error, any()}
    )

    def unassign_project_group_role(group_id, project_id, role_id, opts \\ []) do
      url = "/projects/{project_id}/groups/{group_id}/roles/{role_id}"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{group_id}", to_string(group_id))
      url = String.replace(url, "{role_id}", to_string(role_id))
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
            ref: "#/components/schemas/DeletedRoleAssignmentResource"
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
    Retrieve project group role

    Retrieves a project role assigned to a group.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to inspect.

    * `:group_id` - **required** - `String.t()`
      The ID of the group to inspect.

    * `:role_id` - **required** - `String.t()`
      The ID of the project role to retrieve for the group.
    """
    (
      @type retrieve_project_group_role_opt() :: ExOpenAI.request_option()
      @spec retrieve_project_group_role(
              group_id :: String.t(),
              project_id :: String.t(),
              role_id :: String.t(),
              opts :: [retrieve_project_group_role_opt()]
            ) :: {:ok, ExOpenAI.Components.AssignedRoleDetails.t()} | {:error, any()}
    )

    def retrieve_project_group_role(group_id, project_id, role_id, opts \\ []) do
      url = "/projects/{project_id}/groups/{group_id}/roles/{role_id}"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{group_id}", to_string(group_id))
      url = String.replace(url, "{role_id}", to_string(role_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/AssignedRoleDetails"}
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
    List project roles

    Lists the roles configured for a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to inspect.

    ## Options

    * `:limit` - **optional** - `integer()`
      A limit on the number of roles to return. Defaults to 1000.
      Default: `1000`
      Constraints: minimum: 0, maximum: 1000

    * `:after` - **optional** - `String.t()`
      Cursor for pagination. Provide the value from the previous response's `next` field to continue listing roles.

    * `:order` - **optional** - `:asc | :desc | String.t()`
      Sort order for the returned roles.
      Allowed values: `"asc"`, `"desc"`
      Default: `"asc"`
    """
    (
      @type list_project_roles_opt() ::
              (({:limit, integer()} | {:after, String.t()})
               | {:order, (:asc | :desc) | String.t()})
              | ExOpenAI.request_option()
      @spec list_project_roles(project_id :: String.t(), opts :: [list_project_roles_opt()]) ::
              {:ok, ExOpenAI.Components.PublicRoleListResource.t()} | {:error, any()}
    )

    def list_project_roles(project_id, opts \\ []) do
      url = "/projects/{project_id}/roles"
      url = String.replace(url, "{project_id}", to_string(project_id))
      query_params = Keyword.take(opts, [:limit, :after, :order])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/PublicRoleListResource"}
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
    Create project role

    Creates a custom role for a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to update.

    * `permissions` - **required** - `list(String.t())`
      Permissions to grant to the role.

    * `role_name` - **required** - `String.t()`
      Unique name for the role.

    ## Options

    * `description` - **optional** - `String.t() | nil`
      Optional description of the role.
    """
    (
      @type create_project_role_opt() ::
              {:description, String.t() | nil} | ExOpenAI.request_option()
      @spec create_project_role(
              permissions :: list(String.t()),
              project_id :: String.t(),
              role_name :: String.t(),
              opts :: [create_project_role_opt()]
            ) :: {:ok, ExOpenAI.Components.Role.t()} | {:error, any()}
    )

    def create_project_role(permissions, project_id, role_name, opts \\ []) do
      url = "/projects/{project_id}/roles"
      url = String.replace(url, "{project_id}", to_string(project_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [permissions: permissions, role_name: role_name]
      optional_body_params = Keyword.take(opts, [:description])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:description] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/Role"}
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
    Delete project role

    Deletes a custom role from a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to update.

    * `:role_id` - **required** - `String.t()`
      The ID of the role to delete.
    """
    (
      @type delete_project_role_opt() :: ExOpenAI.request_option()
      @spec delete_project_role(
              project_id :: String.t(),
              role_id :: String.t(),
              opts :: [delete_project_role_opt()]
            ) :: {:ok, ExOpenAI.Components.RoleDeletedResource.t()} | {:error, any()}
    )

    def delete_project_role(project_id, role_id, opts \\ []) do
      url = "/projects/{project_id}/roles/{role_id}"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{role_id}", to_string(role_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/RoleDeletedResource"}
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
    Retrieve project role

    Retrieves a project role.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project.

    * `:role_id` - **required** - `String.t()`
      The ID of the role to retrieve.
    """
    (
      @type retrieve_project_role_opt() :: ExOpenAI.request_option()
      @spec retrieve_project_role(
              project_id :: String.t(),
              role_id :: String.t(),
              opts :: [retrieve_project_role_opt()]
            ) :: {:ok, ExOpenAI.Components.Role.t()} | {:error, any()}
    )

    def retrieve_project_role(project_id, role_id, opts \\ []) do
      url = "/projects/{project_id}/roles/{role_id}"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{role_id}", to_string(role_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/Role"}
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
    Update project role

    Updates an existing project role.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to update.

    * `:role_id` - **required** - `String.t()`
      The ID of the role to update.

    ## Options

    * `description` - **optional** - `String.t() | nil`
      New description for the role.

    * `permissions` - **optional** - `list(String.t()) | nil`
      Updated set of permissions for the role.

    * `role_name` - **optional** - `String.t() | nil`
      New name for the role.
    """
    (
      @type update_project_role_opt() ::
              (({:description, String.t() | nil} | {:permissions, list(String.t()) | nil})
               | {:role_name, String.t() | nil})
              | ExOpenAI.request_option()
      @spec update_project_role(
              project_id :: String.t(),
              role_id :: String.t(),
              opts :: [update_project_role_opt()]
            ) :: {:ok, ExOpenAI.Components.Role.t()} | {:error, any()}
    )

    def update_project_role(project_id, role_id, opts \\ []) do
      url = "/projects/{project_id}/roles/{role_id}"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{role_id}", to_string(role_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [:description, :permissions, :role_name])
      body_params = body_params ++ optional_body_params

      optional_params_to_drop =
        [:description, :permissions, :role_name] |> Enum.reject(&(&1 == :stream))

      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/Role"}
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
    List project user role assignments

    Lists the project roles assigned to a user within a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to inspect.

    * `:user_id` - **required** - `String.t()`
      The ID of the user to inspect.

    ## Options

    * `:limit` - **optional** - `integer()`
      A limit on the number of project role assignments to return.
      Constraints: minimum: 0, maximum: 1000

    * `:after` - **optional** - `String.t()`
      Cursor for pagination. Provide the value from the previous response's `next` field to continue listing project roles.

    * `:order` - **optional** - `:asc | :desc | String.t()`
      Sort order for the returned project roles.
      Allowed values: `"asc"`, `"desc"`
    """
    (
      @type list_project_user_role_assignments_opt() ::
              (({:limit, integer()} | {:after, String.t()})
               | {:order, (:asc | :desc) | String.t()})
              | ExOpenAI.request_option()
      @spec list_project_user_role_assignments(
              project_id :: String.t(),
              user_id :: String.t(),
              opts :: [list_project_user_role_assignments_opt()]
            ) :: {:ok, ExOpenAI.Components.RoleListResource.t()} | {:error, any()}
    )

    def list_project_user_role_assignments(project_id, user_id, opts \\ []) do
      url = "/projects/{project_id}/users/{user_id}/roles"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{user_id}", to_string(user_id))
      query_params = Keyword.take(opts, [:limit, :after, :order])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = []
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [:after, :limit, :order] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/RoleListResource"}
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
    Assign project role to user

    Assigns a project role to a user within a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to update.

    * `:user_id` - **required** - `String.t()`
      The ID of the user that should receive the project role.

    * `role_id` - **required** - `String.t()`
      Identifier of the role to assign.
    """
    (
      @type assign_project_user_role_opt() :: ExOpenAI.request_option()
      @spec assign_project_user_role(
              project_id :: String.t(),
              role_id :: String.t(),
              user_id :: String.t(),
              opts :: [assign_project_user_role_opt()]
            ) :: {:ok, ExOpenAI.Components.UserRoleAssignment.t()} | {:error, any()}
    )

    def assign_project_user_role(project_id, role_id, user_id, opts \\ []) do
      url = "/projects/{project_id}/users/{user_id}/roles"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{user_id}", to_string(user_id))
      query_params = Keyword.take(opts, [])
      url = ExOpenAI.Query.append(url, query_params)
      body_params = [role_id: role_id]
      optional_body_params = Keyword.take(opts, [])
      body_params = body_params ++ optional_body_params
      optional_params_to_drop = [] |> Enum.reject(&(&1 == :stream))
      opts = Keyword.drop(opts, optional_params_to_drop)

      convert_response = fn response ->
        ExOpenAI.Codegen.ResponseConverter.convert_response(
          response,
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/UserRoleAssignment"}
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
    Unassign project role from user

    Unassigns a project role from a user within a project.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to modify.

    * `:user_id` - **required** - `String.t()`
      The ID of the user whose project role assignment should be removed.

    * `:role_id` - **required** - `String.t()`
      The ID of the project role to remove from the user.
    """
    (
      @type unassign_project_user_role_opt() :: ExOpenAI.request_option()
      @spec unassign_project_user_role(
              project_id :: String.t(),
              role_id :: String.t(),
              user_id :: String.t(),
              opts :: [unassign_project_user_role_opt()]
            ) :: {:ok, ExOpenAI.Components.DeletedRoleAssignmentResource.t()} | {:error, any()}
    )

    def unassign_project_user_role(project_id, role_id, user_id, opts \\ []) do
      url = "/projects/{project_id}/users/{user_id}/roles/{role_id}"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{user_id}", to_string(user_id))
      url = String.replace(url, "{role_id}", to_string(role_id))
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
            ref: "#/components/schemas/DeletedRoleAssignmentResource"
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
    Retrieve project user role

    Retrieves a project role assigned to a user.

    ## Parameters

    * `:project_id` - **required** - `String.t()`
      The ID of the project to inspect.

    * `:user_id` - **required** - `String.t()`
      The ID of the user to inspect.

    * `:role_id` - **required** - `String.t()`
      The ID of the project role to retrieve for the user.
    """
    (
      @type retrieve_project_user_role_opt() :: ExOpenAI.request_option()
      @spec retrieve_project_user_role(
              project_id :: String.t(),
              role_id :: String.t(),
              user_id :: String.t(),
              opts :: [retrieve_project_user_role_opt()]
            ) :: {:ok, ExOpenAI.Components.AssignedRoleDetails.t()} | {:error, any()}
    )

    def retrieve_project_user_role(project_id, role_id, user_id, opts \\ []) do
      url = "/projects/{project_id}/users/{user_id}/roles/{role_id}"
      url = String.replace(url, "{project_id}", to_string(project_id))
      url = String.replace(url, "{user_id}", to_string(user_id))
      url = String.replace(url, "{role_id}", to_string(role_id))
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
          %ExOpenAI.Codegen.DocsParser.Schema{ref: "#/components/schemas/AssignedRoleDetails"}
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
end
