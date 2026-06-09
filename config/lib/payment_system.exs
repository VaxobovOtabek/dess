defmodule PaymentSystem do
  alias PaymentSystem.Server.WalletServer
  alias PaymentSystem.WalletSupervisor

  def create_account(account_id) do
    DynamicSupervisor.start_child(WalletSupervisor, {WalletServer, account_id})
  end

  def deposit(account_id, amount) do
    WalletServer.process_transaction(account_id, :deposit, Decimal.new(amount))
  end

  def withdraw(account_id, amount) do
    WalletServer.process_transaction(account_id, :withdraw, Decimal.new(amount))
  end

  def balance(account_id) do
    WalletServer.get_balance(account_id)
  end
end