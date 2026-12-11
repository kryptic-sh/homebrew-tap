# Auto-generated. Source: https://github.com/kryptic-sh/pikr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/pikr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Pikr < Formula
  desc "Vim-modal application launcher — rofi replacement"
  homepage "https://pikr.kryptic.sh/"
  version "0.10.5"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.5/pikr-v0.10.5-aarch64-apple-darwin.tar.gz"
    sha256 "ed353d670ef6cb517970a271b525afcaaba936e59a752f202b547b8e5ca376f3"
  end
  on_intel do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.5/pikr-v0.10.5-x86_64-apple-darwin.tar.gz"
    sha256 "047e258fa0b742b488f69432a6db009074ab4406dedb6046282800f21ce923a7"
  end

  def install
    bin.install "pikr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikr --version")
  end
end
