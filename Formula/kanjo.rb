class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "https://github.com/Kyotu-Technology/kanjo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.0/kanjo-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "63894b94fa420c68149ca6295f138516f8da0682807d9e34ae765e5438852aeb"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.0/kanjo-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "2172306ffc20c0b35f842cbab4cde16591d1f42fa29ce7b41580539f3f51a3ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.0/kanjo-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ea1ac7277875ed5059b08a9c127093e5685a6c503043edc85de05caf818149a0"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.4.0/kanjo-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9571d6b5c8e5e652393313cd4096bebead8704062a07a5eebb7040b163b2e70"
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
