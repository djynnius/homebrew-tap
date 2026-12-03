class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.6.2/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "92ef967243bcc06c97f67f04b325327daba2a4f0b18864c75aa865bdb376a214"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.6.2/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "ffc548eece706757b88e807c5e0fe315a5e779fba61cf00a576d30b8889766db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.6.2/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1b387b944e803a4f93043dfab97b35ea99d798189ac06b8d28a4e2a0f263bc8d"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.6.2/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e38cb05d31bc42fa5f2a2ab8ce1db0ebbd0976538678c9678690c224bc654526"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
