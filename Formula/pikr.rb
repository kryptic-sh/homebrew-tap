# Auto-generated. Source: https://github.com/kryptic-sh/pikr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/pikr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Pikr < Formula
  desc "Vim-modal application launcher — rofi replacement"
  homepage "https://pikr.kryptic.sh/"
  version "0.10.1"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.1/pikr-v0.10.1-aarch64-apple-darwin.tar.gz"
    sha256 "e97d3921c8e043b7ef875373bed04564c7672e482cd3898e90e6cd5e26552038"
  end
  on_intel do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.1/pikr-v0.10.1-x86_64-apple-darwin.tar.gz"
    sha256 "a43584c9ff23d97b5c4157178f59d1508d579d2647de2a9b9402a941b7e06eb3"
  end

  def install
    bin.install "pikr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikr --version")
  end
end
