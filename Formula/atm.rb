# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.49.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.49.0/atm-0.49.0-aarch64-apple-darwin.tar.gz"
      sha256 "9338ce1c537f440883bb5737a925dc2bd39ad8bf287e83cb5a6fc732771c67ef"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.49.0/atm-0.49.0-x86_64-apple-darwin.tar.gz"
      sha256 "9090dafb5f79aab816830bb31e4e6d214b1b69adf1f6e727f387d94b246f58a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.49.0/atm-0.49.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55a138a289c48ae864e0b5e5e45c9a336378f3e745cd50fe20010e5e48d9fe07"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.49.0/atm-0.49.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0337bd7ce34a50419036e796e715f45e4e6c27187f3fb5b89ff9f96b96dada9"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
