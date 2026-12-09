class Nudge < Formula
  desc "A coding agent for your terminal and on the go"
  homepage "https://github.com/nuudge/nudge"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nuudge/nudge/releases/download/v0.8.0/nudge-aarch64-apple-darwin"
      sha256 "fd899f1545d4940502a8bcdcfc1ccadce8826958992295ffd0d20ef858080185"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nuudge/nudge/releases/download/v0.8.0/nudge-x86_64-unknown-linux-gnu"
      sha256 "57b711f58cc3f56c058b5db2e53f7d795cbb3630db502daf2332392e51424d04"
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
    assert_match "0.8.0", shell_output("#{bin}/nudge --version")
  end
end
