defmodule Mix.Tasks.UpdateOpenaiDocs do
  @moduledoc """
  Updates OpenAI API documentation files
  """
  @shortdoc "Download the latest OpenAI docs"

  use Mix.Task

  @impl Mix.Task

  @target_dir "lib/ex_openai/docs"
  def run(_) do
    File.mkdir_p!(@target_dir)
    docs_url = "https://raw.githubusercontent.com/openai/openai-openapi/master/openapi.yaml"

    case System.cmd("curl", ["-fsSL", docs_url, "-o", "#{@target_dir}/docs.yaml"]) do
      {_, 0} -> :ok
      {_, status} -> Mix.raise("Downloading #{docs_url} failed with curl exit status #{status}")
    end
  end
end
