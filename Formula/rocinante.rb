class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.20.0/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "4e0fd957c67d14765581648ed0eda990708e694277ecf6342df5caf7fa518871"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.20.0/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "f4f9bb9b6cb5b8828ed7620d2c290ec348c2b2418abbe85e05085d9c2713dec4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.20.0/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f808724fbdc89d6cbe20ef4d9040f415bdf37cea68ae1477744c3c2e0c13fa2a"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.20.0/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de406553d0a04f3516428944c8657e6d6f7df1266a797c75ae34476c300afc2d"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
