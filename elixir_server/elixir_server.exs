defmodule ElixirThroughputExperiment do
  def run do
    total_requests = 100000

    start_time = System.monotonic_time(:millisecond)

    1..total_requests
    |> Task.async_stream(fn _id ->
      Process.sleep(1)
      :ok
    end, max_concurrency: 100)
    |> Stream.run()

    end_time = System.monotonic_time(:millisecond)
    seconds = (end_time - start_time) / 1000.0

    throughput = Float.round(total_requests / seconds, 2)
    IO.puts("Elixir Lock-free O'tkazuvchanligi: #{throughput} so'rov/sekund (RPS)")
  end
end

ElixirThroughputExperiment.run()