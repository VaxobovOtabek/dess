defmodule PaymentSystem.Core.TransactionLogic do
  alias PaymentSystem.Accounts.Account

  def deposit(%Account{status: :active} = account, amount) do
    if Decimal.gt?(amount, 0) do
      new_balance = Decimal.add(account.balance, amount)
      {:ok, %{account | balance: new_balance, last_updated: DateTime.utc_now()}}
    else
      {:error, :invalid_amount}
    end
  end
  def deposit(%Account{status: status}, _), do: {:error, {:account_not_active, status}}

  def withdraw(%Account{status: :active} = account, amount) do
    cond do
      Decimal.lt?(amount, 0) -> {:error, :invalid_amount}
      Decimal.lt?(account.balance, amount) -> {:error, :insufficient_funds}
      true ->
        new_balance = Decimal.sub(account.balance, amount)
        {:ok, %{account | balance: new_balance, last_updated: DateTime.utc_now()}}
    end
  end
end