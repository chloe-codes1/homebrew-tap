class Omt < Formula
  desc "Ready-made tuios setup for agent-native engineering"
  homepage "https://github.com/chloe-codes1/oh-my-tuios"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.0/omt-aarch64-apple-darwin.tar.gz"
      sha256 "67d5e9413f4819fa80e11ac32cabaf2a62ccdf2e9452e1f35318f6afb14219ba"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.0/omt-x86_64-apple-darwin.tar.gz"
      sha256 "e73831f24ac40635ca84cc0896e384cd3fd5681801d425d0344eeb8e6db2cf29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.0/omt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9226c9692f7bf988f0ae393765699e942331555dad13d3d5c1cda9080d3632f7"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.0/omt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "840e74401f4a5e7835f17534a6a084106ade38260ae36cd15d3d7f6241c3a326"
    end
  end

  def install
    bin.install "omt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omt --version")
  end
end
