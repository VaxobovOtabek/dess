defmodule PaymentSystem.Benchmark do
  def run_stress_test(user_count \\ 50_000) do
    IO.puts("--- STRESS TEST BOSHLANDI: #{user_count} TA PARALLEL AKTOLAR ---")

    {time_micro, results} = :timer.tc(fn ->
      1..user_count
      |> Task.async_stream(fn i ->
        user_id = "User_#{i}"

        # 1. Izolyatsiyalangan yengil jarayon yaratish
        case PaymentSystem.create_account(user_id) do
          {:ok, _pid} -> :ok
          {:error, {:already_started, _}} -> :ok
          _ -> :error
        end

        # 2. Asinxron lock-free mailbox orqali tranzaksiyalarni ijro etish
        PaymentSystem.deposit(user_id, Enum.random(100..1000))
        PaymentSystem.withdraw(user_id, Enum.random(10..50))

        # 3. Holatni tekshirish
        PaymentSystem.balance(user_id)
      end,
      max_concurrency: System.schedulers_online() * 1000,
      timeout: :infinity)
      |> Enum.to_list()
    end)

    success_count = Enum.count(results, fn {:ok, _val} -> true; _ -> false end)
    time_sec = time_micro / 1_000_000
    rps = user_count * 3 / time_sec

    IO.puts("""
    --- EXPERIMENT NATIJALARI ---
    Umumiy vaqt: #{Float.round(time_sec, 2)} soniya
    Muvaffaqiyatli jarayonlar: #{success_count} / #{user_count}
    O'rtacha o'tkazuvchanlik (RPS): #{Float.round(rps, 2)} so'rov/sekund
    """)
  end
end