class Oml < Formula
  desc "Use your Mac as a private LLM server for Claude Code and Codex"
  homepage "https://github.com/chloe-codes1/oh-my-llm"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.1/oml-aarch64-apple-darwin.tar.gz"
      sha256 "ff25f439fa2251cfe89806d22fd0443b454cb23ffbcbdcb5c9e15bf8e273838d"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.1/oml-x86_64-apple-darwin.tar.gz"
      sha256 "93f42e463f12191217d705a3422c28745c3f98066b7a36f7825b36e7be72ab04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.1/oml-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d3389827eeda447ee4ac43713f235c0a209b6f1090ddc3bf9486c3df32f83a0"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.1/oml-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49249169b69c4df3bea6235fb8ca6f7170737e469e661dd1f01d41d2d8268053"
    end
  end

  def install
    bin.install "oml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oml --version")
  end
end
