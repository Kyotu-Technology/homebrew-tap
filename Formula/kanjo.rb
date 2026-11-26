class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "https://github.com/Kyotu-Technology/kanjo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.2.0/kanjo-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "2fb6986fe53d657b405813f3fdc8cfcf89b6aeb1dc39f3ddfa905998ba283efc"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.2.0/kanjo-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7e983980f60b141be7fcb6e22d4df52b5c2450e9b99f0de765a526555427e221"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.2.0/kanjo-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4189a65b25567cba1f73ba820b91e570bb5878efcea0bc3c157f5fbbcfe967ac"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.2.0/kanjo-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be372c0c87ad7a85f2f02ad7708384947ec157578d328408462ae329f2245048"
    end
  end

  def install
    bin.install "kanjo"
    prefix.install "LICENSE", "NOTICE"
  end

  def caveats
    <<~EOS
      Run "kanjo up" once to connect Kanjo to Claude Code and start its background service.
      After "brew upgrade kanjo", run "kanjo service install" so the service restarts on the new binary.
      Before "brew uninstall kanjo", run "kanjo uninstall" to remove the status line, the hooks and the service.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kanjo --version")
  end
end
