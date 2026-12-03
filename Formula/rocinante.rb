class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.0/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "ac3b613cae688936defe6efee05ff30edb16bd21645b529a180a4249c7f9a949"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.0/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "d1c0acd72ab6d12e138972b5b32c9924ed29ec3d17e080d6de2096c1a6b8ebfa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.0/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03c60e4b986525f56c3cf24e49aead4c2a6ab5e9b144bec906a6995d6997c66e"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.0/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "202769e3338475df5c9435306d676e66b5b02faa21ef153e418ce213f87d2e91"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
