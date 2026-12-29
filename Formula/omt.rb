class Omt < Formula
  desc "Ready-made tuios setup for agent-native engineering"
  homepage "https://github.com/chloe-codes1/oh-my-tuios"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.3/omt-aarch64-apple-darwin.tar.gz"
      sha256 "b9e9d16bc21ddb96eaac40cd4d64c7db499ec21a5b4093e6fad8a73233963235"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.3/omt-x86_64-apple-darwin.tar.gz"
      sha256 "7db4483e44ea2bf52521aef079754d8be54211446a4d32128709b0ff3b8430c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.3/omt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02ed9c7efcec0adf284f7bed39c53e9e389d719e0756dde5eb3551b68a8cdfde"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.3/omt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f4923162d38368f2bc8e9fe50df9d1eeffdc6f123eba2b79ae6a6f90fb2c34f"
    end
  end

  def install
    bin.install "omt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omt --version")
  end
end
