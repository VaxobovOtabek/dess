defmodule PaymentSystem.MixProject do
  use Mix.Project

  def project do
    [
      app: :payment_system,
      version: "1.0.0",
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {PaymentSystem.Application, []}
    ]
  end

  defp deps do
    [
      # Yuqori aniqlikdagi matematik hisob-kitoblar (balans uchun) kutubxonasi
      {:decimal, "~> 2.0"}
    ]
  end
end