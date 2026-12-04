class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.1/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "bca701e857abf72978c6cec0d5168093c5e88f19da4a80ba9570fb5655ede0eb"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.1/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "7e88d432cfe3255f8a3b5a5660fe15d0078ca62dd6bef64362c602dc045c1dec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.1/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12702d57787022072e8bdd302749a04f022e42fe6f70519ec17409c4a0b6f321"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.1/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "afff8762439fd0aa1005489382363ea6484b9942847e6ca5eb4da86b215b0204"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
