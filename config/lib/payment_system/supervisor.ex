defmodule PaymentSystem.Supervisor do
  use Supervisor

  def start_link(opts) do
    Supervisor.start_link(__MODULE__, :ok, opts)
  end

  @impl true
  def init(:ok) do
    children = [
      # Aktorlarni unikal identifikator (UUID/ID) bo'yicha ro'yxatga olish reyestri
      {Registry, keys: :unique, name: PaymentSystem.Registry},
      # Dinamik tarzda yangi hamyon aktorlarini (GenServer) ochuvchi va nazorat qiluvchi supervayzer
      {DynamicSupervisor, name: PaymentSystem.WalletSupervisor, strategy: :one_for_one}
    ]

    Supervisor.init(children, strategy: :one_for_one)
  end
end