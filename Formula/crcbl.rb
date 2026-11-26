# Auto-generated. Source: https://github.com/kryptic-sh/crcbl
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/crcbl.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Crcbl < Formula
  desc "Crucible engine's headless control CLI"
  homepage "https://crcbl.kryptic.sh"
  version "0.21.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/crcbl/releases/download/v0.21.0/crcbl-v0.21.0-aarch64-apple-darwin.tar.gz"
    sha256 "47e5d3023fa9f4f651ab778533c410399683b6255871559fbb1652b391b6673c"
  end
  on_intel do
    url "https://github.com/kryptic-sh/crcbl/releases/download/v0.21.0/crcbl-v0.21.0-x86_64-apple-darwin.tar.gz"
    sha256 "3c4e9110165ded5ea3a817f8c6ec5879d8f17ec6ba8c7c9eb42d567841628b52"
  end

  def install
    bin.install "crcbl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crcbl --version")
  end
end
