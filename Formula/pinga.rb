# Gerado por scripts/homebrew-formula.ts no release v0.2.2 de pinga-api/pinga-cli.
# Não edite à mão: o próximo release sobrescreve.
class Pinga < Formula
  desc "Envio de email transacional pela API da Pinga, no terminal"
  homepage "https://docs.pinga.api.br/cli"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.2/pinga-v0.2.2-darwin-arm64.tar.gz"
      sha256 "a73c691bd7475d4ce84a2aa987bdaeacce89b5fff2d08046c50139c04ab3267c"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.2/pinga-v0.2.2-darwin-x64.tar.gz"
      sha256 "bc0f0d96f0c24a2e2b32da7c9de6e68b50545441ecb6221e2a18181de94d8536"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.2/pinga-v0.2.2-linux-arm64.tar.gz"
      sha256 "cb7a64feb1cf3865b8b7fa4108d748b236b42e3de6e849fdb7797b650d842a02"
    end
    on_intel do
      url "https://github.com/pinga-api/pinga-cli/releases/download/v0.2.2/pinga-v0.2.2-linux-x64.tar.gz"
      sha256 "8c30a9c22f1313fff934234aba23a393aa60343318acbfb32076021b4ce22886"
    end
  end

  def install
    bin.install "pinga"
  end

  test do
    assert_match "pinga #{version}", shell_output("#{bin}/pinga --version")
  end
end
