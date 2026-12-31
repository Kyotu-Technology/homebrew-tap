class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "https://github.com/Kyotu-Technology/kanjo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.1/kanjo-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "b36340d18e479648ebb6e27956941eb231fcc82603da70290191c488b2578807"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.1/kanjo-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "76b9d0a11180ed3c08040d21c228e4333c531472449354d166e016be22dce1c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.1/kanjo-0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2922fa51607399b31d4e4503bc795c0b3090ba94125f811d783f49d203fd11d8"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.1/kanjo-0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6bdbf0d62eabedce438ca76714fb4ac5e02bda8156d443cbb8d3221f7696193c"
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
