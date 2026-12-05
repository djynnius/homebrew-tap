class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.2/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "033aa04ab18313e5043fd42f5ff7d932958ea3a3f38455ba6f9394e1caa45160"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.2/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "4672f2316838cca98e8bfd97b1c01c7a6bbb69a7908ac5786976b3d1bd7c5518"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.2/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "69a43adf0979c7cbdc492cd103ca2b057b87fa3339938f496cd3155887c7e0ac"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.2/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d43075c459e5283f921b0e1af617ed1a59a4b8b535181d4dcd0330235c0e7c87"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
