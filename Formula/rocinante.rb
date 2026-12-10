class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.10.0/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "4097f23121dd504aa51cc97d1020980edd8988d5be041204840bde64a4da4394"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.10.0/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "6653a83a52f8510d3c21acec86ac7fca7ff1a777fa3ee760d286f1c227bf6fd8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.10.0/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b6e7b2fb7efd03d4f8722dc617f5b2c141fb1db2b84642741e5b365dcbae07f8"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.10.0/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e41e012fc0966d11ad08de58d938a02280416a8a0ab6c28ce32453de619cd16a"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
