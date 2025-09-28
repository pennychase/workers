defmodule Workers.WorkerTest do

  def run do
    1 .. 9
    |> Enum.map(&spawn_workers/1)
    |> Enum.map(&Task.await/1)
  end
  
  def spawn_workers(i) do
    Task.async(fn ->
      :poolboy.transaction(:worker_pool, fn pid ->
        GenServer.call(pid, {:process_work, i}) end)
    end)
  end
end