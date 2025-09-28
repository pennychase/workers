defmodule Workers.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  defp poolboy_config do
    [
      name: {:local, :worker_pool},
      worker_module: Workers.Worker,
      size: 3,
      max_overflow: 2
    ]
  end

  @impl true
  def start(_type, _args) do
    children = [
      :poolboy.child_spec(:worker_pool, poolboy_config())
    ]

    opts = [strategy: :one_for_one, name: Workers.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
