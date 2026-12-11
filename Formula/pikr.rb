# Auto-generated. Source: https://github.com/kryptic-sh/pikr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/pikr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Pikr < Formula
  desc "Vim-modal application launcher — rofi replacement"
  homepage "https://pikr.kryptic.sh/"
  version "0.10.4"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.4/pikr-v0.10.4-aarch64-apple-darwin.tar.gz"
    sha256 "b229be0f270f43946283a94a6660817bcab812da950f7397054c6822f9b30bbd"
  end
  on_intel do
    url "https://github.com/kryptic-sh/pikr/releases/download/v0.10.4/pikr-v0.10.4-x86_64-apple-darwin.tar.gz"
    sha256 "f53038969959ab65a33ae39d617cf86992be499fd5a751ee57d0aea9d8571050"
  end

  def install
    bin.install "pikr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikr --version")
  end
end
