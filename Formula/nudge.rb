class Nudge < Formula
  desc "A coding agent for your terminal and on the go"
  homepage "https://github.com/nuudge/nudge"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nuudge/nudge/releases/download/v0.8.1/nudge-aarch64-apple-darwin"
      sha256 "9aad8b7964bcf4f20d7af3b9508ac3ed979ea28fdf19f964e9a659598b2536ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nuudge/nudge/releases/download/v0.8.1/nudge-x86_64-unknown-linux-gnu"
      sha256 "9a03c2790dacc8760991f17b79a121dc51731c235439c3dc2ac390785c5d50de"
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
    assert_match "0.8.1", shell_output("#{bin}/nudge --version")
  end
end
