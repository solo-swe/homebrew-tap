# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.53.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.53.0/atm-0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "0d63c1a22686af13fd7eec3580b69def69c881e9234bb04d338c35d3cc3ec18b"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.53.0/atm-0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9b5a7e1ca4b96109b2ee1679925b21640b253859a4f363170e14434c4ead74a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.53.0/atm-0.53.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5b3854014da5bcd5ef1bdbf44f16015620c50c4ff1497fa70a05e9590528bc2"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.53.0/atm-0.53.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ba3afbc0f2e7aece26be6d161139a91eb22643ff8adb978792846b9245ce64e"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
