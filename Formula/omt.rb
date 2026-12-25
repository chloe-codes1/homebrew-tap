class Omt < Formula
  desc "Ready-made tuios setup for agent-native engineering"
  homepage "https://github.com/chloe-codes1/oh-my-tuios"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.1/omt-aarch64-apple-darwin.tar.gz"
      sha256 "af0032038603accebc623cc2acfd86f152e4d5776ba4747a97a15c9cdc600b8b"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.1/omt-x86_64-apple-darwin.tar.gz"
      sha256 "4335916795a0ddb5cc2d893e2485ba85b7a8af586e3db90fad83c84cffcabdaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.1/omt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99cbd88d3cba9e10d327be856adb1b76d86be1df2edef6b75fbd8272678b25e5"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.1/omt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76245b4975df24654bd30338966a53288901a39a16092ed24616ed7a3803ea0a"
    end
  end

  def install
    bin.install "omt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omt --version")
  end
end
