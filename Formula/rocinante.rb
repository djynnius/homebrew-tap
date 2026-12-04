class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.0/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "740efdd22e64e02a695c34c04cf6940e5556e9f78fda15c2aa953524c0bc4b21"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.0/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "3b0982976c140930b8b60623b4902f9041d9fbcdcd043b6d1ee5b6baac3aba28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.0/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9db70bdd9c68636caeced685183f19ea49ebdfd8583085b30ac08dc5c41548ab"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.9.0/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b4098dd68e8a57e15fe70a1c41e7e00ec3eaed1399aa67e8870c6fe06662695"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
