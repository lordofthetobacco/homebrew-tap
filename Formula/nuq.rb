class Nuq < Formula
  desc "Lightweight meta harness for Claude Code, Codex and Copilot agents"
  homepage "https://github.com/lordofthetobacco/nuq"
  url "https://github.com/lordofthetobacco/nuq/releases/download/v0.1.2/nuq-0.1.2-macos-universal.tar.gz"
  sha256 "4c43e77d86e5b52f894a7e2f4a1b8bd89332c876783a9f01613645900df925dc"

  depends_on "tmux"

  on_linux do
    on_arm do
      url "https://github.com/lordofthetobacco/nuq/releases/download/v0.1.2/nuq-0.1.2-linux-aarch64.tar.gz"
      sha256 "10e30d035a7adb9723f5640f13a067547b6a85f68679e2b961cbab759d45a715"
    end
    on_intel do
      url "https://github.com/lordofthetobacco/nuq/releases/download/v0.1.2/nuq-0.1.2-linux-x86_64.tar.gz"
      sha256 "7a869784513730aaef7b43d683b8b1968434e5ddfa379799652a05c1a6fa6de0"
    end
  end

  def install
    bin.install "bin/nuq"
    pkgshare.install "LICENSES"
  end

  test do
    assert_equal "nuq #{version}", shell_output("#{bin}/nuq version").strip
  end
end
