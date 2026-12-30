class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.21.0/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "f6c3e30be8d2bf53cef814317a4a2124ab59c303bbaaa0cb9a99c91d70be5e31"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.21.0/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "5438c75267e7e868664003eb2293b75e365ed73381aaae6c066c2c5764112e41"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.21.0/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "771a58043ba4678c76ce37bb67711fb34edf712d1e480c140ac245921375098a"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.21.0/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "441985dfae8e4151344ee76cf58bfe8021db1865f93d43f17e8affed04b84081"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
