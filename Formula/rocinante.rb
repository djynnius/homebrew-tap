class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.22.0/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "48aadfa50f4dde938e3770e53e44982f1a1dd56c31a399ab571c157043eb9838"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.22.0/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "78168a810aa129ab9c014d973281aeb600a30041e85187abdb1e675b88586f37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.22.0/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c962520d0f9f80fc699ad2ad08b53afea12359ec861dea205a62aafc02917b4"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.22.0/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a67dfba7692ce24d7628927cd9d5d25be7a3f60940adb9e0532dd594fa274b3e"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
