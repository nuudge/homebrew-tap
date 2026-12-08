class Nudge < Formula
  desc "A coding agent for your terminal and on the go"
  homepage "https://github.com/nuudge/nudge"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nuudge/nudge/releases/download/v0.7.0/nudge-aarch64-apple-darwin"
      sha256 "7406788e03186068548732a32d5ba3921adebc9acaf05518264ab3c8ac09d14c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nuudge/nudge/releases/download/v0.7.0/nudge-x86_64-unknown-linux-gnu"
      sha256 "8aa177cfc58bef862e13bd15d7b4aaf5bf4fce8b7ddafa0820ba28ea8f0e8108"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    # The release asset is a bare binary named after its target triple;
    # rename it to plain "nudge" on install.
    bin.install Dir["nudge-*"].first => "nudge"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/nudge --version")
  end
end
