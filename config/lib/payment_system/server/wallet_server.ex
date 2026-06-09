defmodule PaymentSystem.Server.WalletServer do
  use GenServer, restart: :transient
  alias PaymentSystem.Core.TransactionLogic

  # --- Tashqi Klient API ---
  def start_link(account_id) do
    GenServer.start_link(__MODULE__, account_id, name: via_tuple(account_id))
  end

  def process_transaction(account_id, type, amount) do
    GenServer.call(via_tuple(account_id), {:transaction, type, amount})
  end

  def get_balance(account_id) do
    GenServer.call(via_tuple(account_id), :get_balance)
  end

  # --- Ichki GenServer Callbacks (Asinxron Mailbox mantiqi) ---
  @impl true
  def init(account_id) do
    # Har bir aktor mikroxotiraga ega mustaqil sub-tizim sifatida ochiladi
    {:ok, PaymentSystem.Accounts.Account.new(account_id)}
  end

  @impl true
  def handle_call({:transaction, :deposit, amount}, _from, state) do
    case TransactionLogic.deposit(state, amount) do
      {:ok, new_state} -> {:reply, {:ok, new_state.balance}, new_state}
      error -> {:reply, error, state}
    end
  end

  @impl true
  def handle_call({:transaction, :withdraw, amount}, _from, state) do
    case TransactionLogic.withdraw(state, amount) do
      {:ok, new_state} -> {:reply, {:ok, new_state.balance}, new_state}
      error -> {:reply, error, state}
    end
  end

  @impl true
  def handle_call(:get_balance, _from, state) do
    {:reply, {:ok, state.balance}, state}
  end

  # Jarayonni unikal nomi orqali manzillash tuzilmasi
  defp via_tuple(id), do: {:via, Registry, {PaymentSystem.Registry, id}}
end