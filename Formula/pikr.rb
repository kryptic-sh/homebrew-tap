# Auto-generated. Source: https://github.com/kryptic-sh/pikr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/pikr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Pikr < Formula
  desc "Vim-modal application launcher — rofi replacement"
  homepage "https://pikr.kryptic.sh/"
  version "0.10.3"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.3/pikr-v0.10.3-aarch64-apple-darwin.tar.gz"
    sha256 "463e508d36fbc098fcea0e713c0fb754fdbf9f2b6cf9d6b07d2c7b944dd71345"
  end
  on_intel do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.3/pikr-v0.10.3-x86_64-apple-darwin.tar.gz"
    sha256 "081f30421a20088ed4b96967147920368f81a127cc0c34a525cc2f7b3218c1f7"
  end

  def install
    bin.install "pikr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikr --version")
  end
end
