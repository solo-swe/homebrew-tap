# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.50.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.50.0/atm-0.50.0-aarch64-apple-darwin.tar.gz"
      sha256 "2a007eea7280ce06a0425d104829b73bbed1db359de5585eea0ba90a4fd08fda"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.50.0/atm-0.50.0-x86_64-apple-darwin.tar.gz"
      sha256 "c49a6b96ef2b8267663cab28bd3e13293e322e95bdd9c7de60bae4a0396537a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.50.0/atm-0.50.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b1a47ddc60a623423692a5d3bb33f3a77a43319ff3bc818a03220e946eb08e9"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.50.0/atm-0.50.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f83b1b11e0fb005cb24bffa574673d0c0643d36f228e4634174ef8812992002c"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
