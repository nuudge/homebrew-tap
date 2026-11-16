class Nudge < Formula
  desc "A coding agent for your terminal and on the go"
  homepage "https://github.com/nuudge/nudge"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nuudge/nudge/releases/download/v0.6.0/nudge-aarch64-apple-darwin"
      sha256 "0c094d7f66b275ea04044638a26e5df853df628ec354a59e429e031e57e48484"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nuudge/nudge/releases/download/v0.6.0/nudge-x86_64-unknown-linux-gnu"
      sha256 "e4cc5cf1455c54d5354704366cf76647520461b3144428f879f1398e78aaac6b"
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
    assert_match "0.6.0", shell_output("#{bin}/nudge --version")
  end
end
