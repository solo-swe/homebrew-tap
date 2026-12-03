# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.47.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.47.0/atm-0.47.0-aarch64-apple-darwin.tar.gz"
      sha256 "cef3740a46b526839d34cb2cc16d41a1d7a9089b907204f809ab68c41e937e3d"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.47.0/atm-0.47.0-x86_64-apple-darwin.tar.gz"
      sha256 "fd892c3cfe31e48890f6755c63ee6edb885c6c70ca30b5f2e915fb798e122ec1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.47.0/atm-0.47.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1d3a35e15d7f1a950186c458a6fec9183099ff78fe8066a43acb7c4ec6cb69e"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.47.0/atm-0.47.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b057fd3f83d28ddbaeb940f591f5ee885b096e1e5efea770c306911ec54255d"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
