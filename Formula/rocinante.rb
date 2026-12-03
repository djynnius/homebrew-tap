class Rocinante < Formula
  desc "Terminal coding agent for local models with MCP, LSP, and subagents"
  homepage "https://github.com/djynnius/rocinante"
  version "1.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.1/rocinante-aarch64-apple-darwin.tar.gz"
      sha256 "ebacec5dec21c9a497630b7040df758c206bc3c75eab358250a0d2df3b667e73"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.1/rocinante-x86_64-apple-darwin.tar.gz"
      sha256 "7e67bbf2863d2db89701febd1581efbebcd69c93573c0386648a0de6b83e08e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.1/rocinante-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fbb22adafb8e96a87d745913560f188ba8457bea88d6c0d810da7ce7665fc485"
    end
    on_intel do
      url "https://github.com/djynnius/rocinante/releases/download/v1.7.1/rocinante-x86_64-unknown-linux-musl.tar.gz"
      sha256 "601c7a8f92917288123a0b2b9d2d83d5278e278231d90a29947fac969b00bd72"
    end
  end

  def install
    bin.install "rocinante"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rocinante --version")
  end
end
