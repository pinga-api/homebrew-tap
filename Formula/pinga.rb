# Gerado por scripts/homebrew-formula.ts no release v0.2.1 de pinga-api/pinga-cli.
# Não edite à mão: o próximo release sobrescreve.
class Pinga < Formula
  desc "Envio de email transacional pela API da Pinga, no terminal"
  homepage "https://docs.pinga.api.br/cli"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.1/pinga-v0.2.1-darwin-arm64.tar.gz"
      sha256 "cf1f75dfae30ced5dc51df807aa554d5c3f14f4eacd950de9be19af1aaca7f66"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.1/pinga-v0.2.1-darwin-x64.tar.gz"
      sha256 "806edb79f25d54a7dd23ea35e3d0e9e4c75281afc04515cc4594177c50622cae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.1/pinga-v0.2.1-linux-arm64.tar.gz"
      sha256 "f5922cc9888eca014f13907a9bce7896f8f383bb462acabc1d8a810362185214"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.1/pinga-v0.2.1-linux-x64.tar.gz"
      sha256 "6e00ef6676c46d3e96364cabce723b4937afecb196505f34e1019333f4211b0a"
    end
  end

  def install
    bin.install "pinga"
  end

  test do
    assert_match "pinga #{version}", shell_output("#{bin}/pinga --version")
  end
end
