class Kanjo < Formula
  desc "Offline cost and limit monitor for Claude Code"
  homepage "https://github.com/Kyotu-Technology/kanjo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.1/kanjo-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "72528d864a46091ac29c08e61a66c5e7778d17b69ac1dca3a6e4cab64b3175e3"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.1/kanjo-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "e5fac321d08d1a74eb16694f6952c562a2e6a1abdc32b26d6ab9d1625685e47b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.1/kanjo-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c08b780f3e55a6c783f978f87e31f92d3789f780a8eb7a1398f574d3576563bf"
    end
    on_intel do
      url "https://github.com/Kyotu-Technology/kanjo/releases/download/v0.5.1/kanjo-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6535ba7241b5f25db0333a9cd6e9b967f2362a73d4c7f45f745d7646fe5f0da"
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
