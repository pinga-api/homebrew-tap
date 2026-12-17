# Gerado por scripts/homebrew-formula.ts no release v0.3.0 de pinga-api/pinga-cli.
# Não edite à mão: o próximo release sobrescreve.
class Pinga < Formula
  desc "Envio de email transacional pela API da Pinga, no terminal"
  homepage "https://docs.pinga.api.br/cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.3.0/pinga-v0.3.0-darwin-arm64.tar.gz"
      sha256 "4691f64c615a9d9439378756301c6b73340d5db4992e412a503ee941c58eda89"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.3.0/pinga-v0.3.0-darwin-x64.tar.gz"
      sha256 "e7e3f07cec6a668c284812e7425997b28191c3c57bd6650aebdc03bf80cd80e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.3.0/pinga-v0.3.0-linux-arm64.tar.gz"
      sha256 "e080772bd3c182d9a3d60c322dd97a8a05f7bbfbcb29dbd6781059d9d33d3a4e"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.3.0/pinga-v0.3.0-linux-x64.tar.gz"
      sha256 "f113ae3178654b04eaeb2a9bec45a08cbf30d44aadcefa248b14209f2cf226b6"
    end
  end

  def install
    bin.install "pinga"
  end

  test do
    assert_match "pinga #{version}", shell_output("#{bin}/pinga --version")
  end
end
