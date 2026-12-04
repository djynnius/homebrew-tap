class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.0/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "16a039b6b7048eb463fb9424ef7a5c87e690c2c1c7c8f2f63856abd29fa41822"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.0/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "d239fdc1dee195f8ffbc0cb03d4276907abaa02eda7341315352ef3aaecaa324"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.0/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d23b758f998649789a1a2310e20db0fcb832f89252d73338da6d05881483176"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.8.0/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b7a0c2c8d4c4c7ad78370707a4c797ff1ed7cf2298c71cf05a2fd73305b44562"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
