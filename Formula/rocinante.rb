class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.1/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "3f479b0f863d5231182d64f334d1b2363d3885a3c5e386a908f22bfbd1ef4f87"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.1/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "92d3298cd8f4a4990336358695b634597fa83a2823f19c1b88e1c941b20ad9a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.1/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9d78d9ee260c34386f758af55a3636f7460027273cb0d6d2d0345e691df9538"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.1/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44b6be333166c46b56ec65192690f2c1701b4f3a11d4c9bae32fc817124823d0"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
