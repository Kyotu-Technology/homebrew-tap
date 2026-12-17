class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "https://github.com/Kyotu-Technology/kanjo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.3.0/kanjo-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "70bb7b825d832acce21ec11465191e8be8d1ca65a802cc14622985923c65d6c4"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.3.0/kanjo-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "180813a7ae60a6fa2c5b26b040207add5991818673b7ff9256316e0228a13890"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.3.0/kanjo-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1771e721ad779805c336c3668dd5947dfaf91d1c3c5cf74c594f9c6b66f54a30"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.3.0/kanjo-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0d26f21912757f0d9ada3b913d7917b458b6837d1d725333593abe0f5caf504"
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
