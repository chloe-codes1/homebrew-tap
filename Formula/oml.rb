class Oml < Formula
  desc "Use your Mac as a private LLM server for Claude Code and Codex"
  homepage "https://github.com/chloe-codes1/oh-my-llm"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.2/oml-aarch64-apple-darwin.tar.gz"
      sha256 "c7294751e7357af6b66ce74229c8d1fd2376b4a1fbb1ae1a530d4be5d86d5a0b"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.2/oml-x86_64-apple-darwin.tar.gz"
      sha256 "eaea81a0cbc9b5f2b516275e2e25a070c50eb3fdcf906ed52d050a4de6cb38b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.2/oml-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91e1e26d21c87b84f9eccfadfe6f24f742be8e6df8426a83ca64b8c837ea6dd9"
    end
    on_intel do
      url "https://github.com/chloe-codes1/oh-my-llm/releases/download/v0.1.2/oml-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ef2a00dc954cdc0572d0380342ba91ae6ccc386a35d184c566b929951887b62"
    end
  end

  def install
    bin.install "oml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oml --version")
  end
end
