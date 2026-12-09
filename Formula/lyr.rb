# Auto-generated. Source: https://github.com/kryptic-sh/lyr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/lyr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Lyr < Formula
  desc "Desktop status bar for Wayland, Windows and macOS"
  homepage "https://github.com/kryptic-sh/lyr"
  version "0.7.1"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/lyr/releases/download/v0.7.1/lyr-v0.7.1-aarch64-apple-darwin.tar.gz"
    sha256 "7fe72e3cc5a91aecbc344f7220367e6c37a23865d5f7d3419d9df550e8d0a2c7"
  end
  on_intel do
    url "https://github.com/kryptic-sh/lyr/releases/download/v0.7.1/lyr-v0.7.1-x86_64-apple-darwin.tar.gz"
    sha256 "228f7921f1935c30dab7e5925d462d5d10a88ec31062a10cf1d39fe5246895c7"
  end

  def install
    bin.install "lyr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyr --version")
  end
end
