class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "https://github.com/Kyotu-Technology/kanjo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.0/kanjo-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "25e86a7c7e392eb2fad6ce5b23f7d987beaa7e16d5409de799331a5888988d6f"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.0/kanjo-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "df002f5075a85fba45ac90e6154bd261a34e498650a5400fbc918dfdfb93a0e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.0/kanjo-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "364387367ba05bbaab36fc07df0dfe61aa3135caeba224584117404e2714f841"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.0/kanjo-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e78cec786c23611de97234ccef900b49f16eb0d994aef18a671ac805aa0a4c4"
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
