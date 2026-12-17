# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.51.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.51.0/atm-0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac2a1445cf37a9adeec754158322d63585babf26f2b47f6cf7c686db5743f05d"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.51.0/atm-0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "fac421861642928f97a3609a40ddb5e741e486bd687184ac4a2d6d2c3710247e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.51.0/atm-0.51.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d1242d7df49a3267ccff71c3d8f35d26fe7cd5531cb6c4b266b17aa4d0459aa5"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.51.0/atm-0.51.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f079045f73ba74058d8554a8ab308ff26e01c7ba0d15dce4aaea099146188e8"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
