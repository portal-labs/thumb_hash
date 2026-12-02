defmodule ThumbHash.MixProject do
  use Mix.Project

  def project do
    [
      app: :thumb_hash,
      name: "ThumbHash",
      description: "An Elixir bridge to the Rust ThumbHash library.",
      version: "0.3.0",
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      package: package(),
      source_url: "https://github.com/portal-labs/thumb_hash",
      homepage_url: "https://github.com/portal-labs/thumb_hash"
    ]
  end

  defp package() do
    [
      files:
        ~w(lib native/thumb_hash/src native/thumb_hash/.cargo native/thumb_hash/Cargo.toml native/thumb_hash/Cargo.lock native/thumb_hash/LICENSE native/thumb_hash/README.md .formatter.exs mix.exs README* LICENSE*),
      licenses: ["MIT"],
      links: %{"GitHub" => "https://github.com/portal-labs/thumb_hash"}
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:image, ">= 0.55.2 and < 1.0.0"},
      {:rustler, "~> 0.38"},
      {:ex_doc, ">= 0.0.0", only: :dev, runtime: false}
    ]
  end
end
