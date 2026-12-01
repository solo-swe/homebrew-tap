# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.45.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.45.0/atm-0.45.0-aarch64-apple-darwin.tar.gz"
      sha256 "a677b25c90cdd2bea0210694798a0172e1e922f812173ee79d4e5b715fb67425"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.45.0/atm-0.45.0-x86_64-apple-darwin.tar.gz"
      sha256 "2f14d5293b53ad868fa26f44613e2afbf1f63a76f120f24a6c78e5ee35be50e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.45.0/atm-0.45.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9009d06cfaeaba7f6652a3d1621a8f9a4309d2f1eff8b746a337a33f621d605"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.45.0/atm-0.45.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5f94351602a63c7d659780e806d19f7dbc27598cff5b5df5b11d2e9cf39f473"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
