defmodule BurritoRebar3Test.MixProject do
  use Mix.Project

  def project do
    [
      app: :burrito_rebar3_test,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      releases: releases(),
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {BurritoRebar3Test, []}
    ]
  end

  def releases do
    [
      jiffy_app: [
        steps: [:assemble, &Burrito.wrap/1],
        burrito: [
          targets: [
            macos: [os: :darwin, cpu: :aarch64],
            linux_amd64: [os: :linux, cpu: :x86_64],
            linux_aarch64: [os: :linux, cpu: :aarch64],
            windows: [os: :windows, cpu: :x86_64]
          ]
        ]
      ]
    ]
  end

  defp deps do
    [
      {:jiffy, "~> 1.1"},
      {:usb, "~> 0.2"},
      {:test_nif, path: "test_nif", manager: :rebar3},
      {:burrito, path: "../burrito"}
    ]
  end
end
