# Gerado por scripts/homebrew-formula.ts no release v0.2.0 de pinga-api/pinga-cli.
# Não edite à mão: o próximo release sobrescreve.
class Pinga < Formula
  desc "Envio de email transacional pela API da Pinga, no terminal"
  homepage "https://docs.pinga.api.br/cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.0/pinga-v0.2.0-darwin-arm64.tar.gz"
      sha256 "395530606b62dc9685e1d1e4388ff1d8f6afc490e6994906981536893a7b7a9f"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.0/pinga-v0.2.0-darwin-x64.tar.gz"
      sha256 "d77b4ec32041bd8522495835170b8cdeec4dbff75dd3fe8a71942c0b344e0597"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.0/pinga-v0.2.0-linux-arm64.tar.gz"
      sha256 "7a038117991b32d8d4de08e101ee1de149a3f4ab70501cceda6c2c84b9a3a8ce"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.0/pinga-v0.2.0-linux-x64.tar.gz"
      sha256 "6745dcdef8641051fa314e8bff00098306cfcb8ad08665a0e8e5a4417900c0f1"
    end
  end

  def install
    bin.install "pinga"
  end

  test do
    assert_match "pinga #{version}", shell_output("#{bin}/pinga --version")
  end
end
