# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.52.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.52.0/atm-0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "ff64d6d3d486c7c48c1b5a6d77aa257b6c0c166c0fcf624bc17699c2def2080c"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.52.0/atm-0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9d6c1d138fd41c67503df2832cb76113e6b69ec6d4c67dd41288f02bf23034b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.52.0/atm-0.52.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "80520f9fb08082ac9d965a30057632fce53294b2fa313c7b712c7cc04dacccee"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.52.0/atm-0.52.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9ba89429313d03ccc7beeed9b2763c2098d8c0eecbb98d710b573e770175d53"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
