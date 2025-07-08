defmodule SwissFiles.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SwissFiles.Repo,
      {DNSCluster, query: Application.get_env(:swiss_files, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SwissFiles.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: SwissFiles.Finch}
      # Start a worker by calling: SwissFiles.Worker.start_link(arg)
      # {SwissFiles.Worker, arg}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: SwissFiles.Supervisor)
  end
end
