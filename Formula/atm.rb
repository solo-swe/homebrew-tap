# Written by agentic-task-manager's release (packaging/homebrew-formula.sh): don't edit it by hand.
class Atm < Formula
  desc "Agentic Task Manager: file-based tasks for agentic development, and their dashboard"
  homepage "https://github.com/solo-swe/agentic-task-manager"
  version "0.46.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.46.0/atm-0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "caff5e8528e7e92f0b9a24b3f2329cad9f96a495f3fd2ebcd4043cda4d241b43"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.46.0/atm-0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "83798c8f99c0d1fa4e401308159d1864f9fc601e791e42cf4e691e63614fa582"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.46.0/atm-0.46.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8aebee46d38ff0d8c4f1c3c457bc63c827d1cfc2cb2bd733b23a9e2c7cb8dd82"
    end
    on_intel do
      url "https://github.com/solo-swe/agentic-task-manager/releases/download/v0.46.0/atm-0.46.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8977b3400d57ea2447676654a7bb18ec14963b5a33cae2cff7cb935dc00308e"
    end
  end

  def install
    bin.install "atm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/atm version").strip
  end
end
