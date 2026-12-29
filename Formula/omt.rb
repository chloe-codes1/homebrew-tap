class Omt < Formula
  desc "Ready-made tuios setup for agent-native engineering"
  homepage "https://github.com/chloe-codes1/oh-my-tuios"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.4/omt-aarch64-apple-darwin.tar.gz"
      sha256 "bc19b9fc4030ec07d06f628d827d10f6c0ef3c5a339dd87a353b2fd6d59df0b3"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.4/omt-x86_64-apple-darwin.tar.gz"
      sha256 "7991a20b84b7780616bc5bc2beb50ee93731b87e8680eda90424ef1547be578f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.4/omt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f0f17a0b0c5b0eb31556c11f397f119d1d6d72da09d20b32589616ce24ef7843"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-tuios/releases/download/v0.1.4/omt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b21a3768cc800f4be4f27d9e2c61014d94845fc9ae159e54af4107f3f8ca2286"
    end
  end

  def install
    bin.install "omt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omt --version")
  end
end
