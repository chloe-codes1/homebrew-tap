class Omt < Formula
  desc "Ready-made tuios setup for agent-native engineering"
  homepage "https://github.com/chloe-codes1/oh-my-tuios"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.2/omt-aarch64-apple-darwin.tar.gz"
      sha256 "871b1aec433df7f9e8ab7bad08b7114eb980e37459f52028c0fe5b4d2e547a1a"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.2/omt-x86_64-apple-darwin.tar.gz"
      sha256 "6887f0953c6d202b33588e10c4c8993ca9cda4fb0309e097ff797a8000db89a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.2/omt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b58beb3248d9b926370ac1c07ba66aedcc21c1f19ef2b780af71d14caa51d8ea"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.2/omt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7946368e48f3994ef1586f7dd68245ece735891763078058dfb0929887032844"
    end
  end

  def install
    bin.install "omt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omt --version")
  end
end
