# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.48.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.48.0/atm-0.48.0-aarch64-apple-darwin.tar.gz"
      sha256 "a41f166f15c71be2e33f52cc43d9c408d1f7b29ad053ccfcc767b7e0d0d30a13"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.48.0/atm-0.48.0-x86_64-apple-darwin.tar.gz"
      sha256 "30a1221992fb6a5699430311aebc01dd9c686323e047814eda3b0806190a4488"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.48.0/atm-0.48.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "025c4b46ecebe651b6d54c9a355e5dfc2e6a0e594ae053e575d545a365b21baa"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.48.0/atm-0.48.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "705b6e9e5560df548883019985f677c0649129c33101da8d3e2528ab490797ec"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
