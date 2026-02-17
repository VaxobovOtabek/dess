defmodule Benchmark do
  def run(target_name, port, count) do
    IO.puts("\n🚀 #{target_name} (Port #{port}) ga #{count} ta ulanish boshlanmoqda...")
    
    # Linux/Mac uchun limitni oshirish (Windowsda ishlamasligi mumkin, zarari yo'q)
    {_, 0} = System.cmd("ulimit", ["-n", "100000"], stderr_to_stdout: true) rescue _ -> :ok

    tasks = 
      1..count
      |> Task.async_stream(fn _ -> connect(port) end, max_concurrency: 1000, timeout: :infinity)
      |> Enum.to_list()

    success = Enum.count(tasks, fn {:ok, res} -> res == :ok; _ -> false end)
    IO.puts("✅ #{target_name}: #{success} ta ulanish ushlab turilibdi.")
    Process.sleep(:infinity)
  end

  defp connect(port) do
    # TCP orqali ulanib, aloqani uzmasdan ushlab turish
    case :gen_tcp.connect(~c"localhost", port, [:binary, active: false], 5000) do
      {:ok, _socket} -> :ok
      _ -> :error
    end
  end
end

# Ishga tushirish argumentlarini o'qish
[target_str, count_str] = System.argv()
count = String.to_integer(count_str)

case String.upcase(target_str) do
  "PYTHON" -> Benchmark.run("PYTHON", 4000, count)
  "ELIXIR" -> Benchmark.run("ELIXIR", 4001, count)
  "JAVA"   -> Benchmark.run("JAVA",   4002, count)
  _        -> IO.puts("Xato! Target tanlang: PYTHON, ELIXIR yoki JAVA")
end