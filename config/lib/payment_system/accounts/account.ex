defmodule PaymentSystem.Accounts.Account do
  defstruct [:id, :balance, :currency, :status, :last_updated]

  @type t :: %__MODULE__{
    id: String.t(),
    balance: Decimal.t(),
    currency: String.t(),
    status: :active | :blocked | :suspended,
    last_updated: DateTime.t()
  }

  def new(id, currency \\ "UZS") do
    %__MODULE__{
      id: id,
      balance: Decimal.new("0.00"),
      currency: currency,
      status: :active,
      last_updated: DateTime.utc_now()
    }
  end
end