defmodule SpandexEcto.MixProject do
  use Mix.Project

  @source_url "https://github.com/surgeventures/spandex_ecto"
  @version "0.9.0"

  def project do
    [
      app: :spandex_ecto,
      description: description(),
      docs: docs(),
      version: @version,
      elixir: "~> 1.6",
      start_permanent: Mix.env() == :prod,
      test_coverage: [tool: ExCoveralls],
      preferred_cli_env: [
        coveralls: :test
      ],
      deps: deps(),
      package: package()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp package do
    [
      name: :spandex_ecto,
      maintainers: ["Greg Mefford"],
      licenses: ["MIT"],
      links: %{
        "Changelog" => "https://hexdocs.pm/spandex_ecto/changelog.html",
        "GitHub" => @source_url,
        "Sponsor" => "https://github.com/sponsors/GregMefford"
      }
    ]
  end

  defp description() do
    """
    Tools for integrating Ecto with Spandex.
    """
  end

  defp docs do
    [
      main: "readme",
      extras: [
        "README.md"
      ]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:spandex, "~> 4.1", organization: "fresha", hex: :spandex_fresha},

      {:ex_doc, ">= 0.0.0", only: :dev},
      {:git_ops, "~> 2.6.1", only: :dev}
    ]
  end
end
