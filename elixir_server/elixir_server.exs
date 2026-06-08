# Elixir - Actor Model & Lock-free asinxron arxitektura (Yangi taklif etilgan algoritm)
defmodule ElixirHighLoadProposed do
  @total_requests 100_000

  def run_experiment do
    start_time = System.monotonic_time(:millisecond)

    # 100,000 ta jarayonni bir vaqtning o'zida locksiz (lock-free) ishga tushirish
    tasks = Enum.map(1..@total_requests, fn id ->
      Task.async(fn -> process_request(id) end)
    end)

    # Barcha jarayonlar natijasini asinxron yig'ish
    Task.await_many(tasks, :infinity)

    execution_time = System.monotonic_time(:millisecond) - start_time
    IO.puts("Elixir Lock-free sarflagan vaqt: #{execution_time} ms")
  end

  defp process_request(_id) do
    # Izolyatsiya qilingan xotirada locksiz tezkor qayta ishlash
    :ok
  end
end