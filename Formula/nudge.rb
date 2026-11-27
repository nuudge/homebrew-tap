class Nudge < Formula
  desc "A coding agent for your terminal and on the go"
  homepage "https://github.com/nuudge/nudge"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nuudge/nudge/releases/download/v0.6.1/nudge-aarch64-apple-darwin"
      sha256 "247948dc17a695a65344a311dda7df671cdf85bd4a2f91fabe1c37a5d3c26fb5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nuudge/nudge/releases/download/v0.6.1/nudge-x86_64-unknown-linux-gnu"
      sha256 "54598f493749ffdfe53352d0429da79e0210e1c0584b8715a4ae1cd5241056ae"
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
    assert_match "0.6.1", shell_output("#{bin}/nudge --version")
  end
end
