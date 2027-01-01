class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "https://github.com/Kyotu-Technology/kanjo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.2/kanjo-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "1190dece7f96bbfe8b11b9b10cb8bc6d9e2b7ef492b7cb36ce67e6ec2d9341cb"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.2/kanjo-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "fe09d28a7b3776599881af00067489292d0dcd7cea00f0e0789fba5a2df1aacc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.2/kanjo-0.5.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3e021eb2536e04f70f1695110d424023aa928efa09e9082f57eaa94284cd9d06"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.2/kanjo-0.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "82c900c2711a0be5148ed30a88a8e9d87dec17197b71dd9fbc7df9011a9c8181"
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
