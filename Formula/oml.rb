class Oml < Formula
  desc "Use your Mac as a private LLM server for Claude Code and Codex"
  homepage "https://github.com/chloe-codes1/oh-my-llm"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.0/oml-aarch64-apple-darwin.tar.gz"
      sha256 "1d595945b1c795fb1f62cc00899968f0eb56ccd2ef7c96f788fa0de27ac4f4d9"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.0/oml-x86_64-apple-darwin.tar.gz"
      sha256 "7896d35bc1bfb82fee57efd93ed556a79787fd0b13b988b3667b97384c89dab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.0/oml-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f6a76ec1104b4395725984815e47c764dbec60ffaa7c5488382df0acf1825a4"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.0/oml-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f12dcfc3ce97b26da0a7d9d74ce669fa7e3314e749ef5cbc54ec585ffeb36d5a"
    end
  end

  def install
    bin.install "oml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oml --version")
  end
end
