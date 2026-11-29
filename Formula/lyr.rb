# Auto-generated. Source: https://github.com/kryptic-sh/lyr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/lyr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Lyr < Formula
  desc "Desktop status bar for Wayland, Windows and macOS"
  homepage "https://github.com/kryptic-sh/lyr"
  version "0.7.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/lyr/releases/download/v0.7.0/lyr-v0.7.0-aarch64-apple-darwin.tar.gz"
    sha256 "a0e5324b1467cbd89ddfd1cd7316cddbc662dfd08e62cb10571ed629e97f04fc"
  end
  on_intel do
    url "https://github.com/kryptic-sh/lyr/releases/download/v0.7.0/lyr-v0.7.0-x86_64-apple-darwin.tar.gz"
    sha256 "c2930f486b5f73e1dcd5b558925e8b8e5fa2e22da5f35ff85c5fa4bc3ab38cfd"
  end

  def install
    bin.install "lyr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyr --version")
  end
end
