defmodule PaymentSystem.Application do
  use Application

  @impl true
  def start(_type, _args) do
    # Loyihadagi barcha jarayonlarni nazorat qiluvchi va boshqaruvchi tuzilma
    PaymentSystem.Supervisor.start_link(name: PaymentSystem.Supervisor)
  end
end