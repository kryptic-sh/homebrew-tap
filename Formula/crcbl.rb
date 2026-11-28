# Auto-generated. Source: https://github.com/kryptic-sh/crcbl
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/crcbl.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Crcbl < Formula
  desc "Crucible engine's headless control CLI"
  homepage "https://crcbl.kryptic.sh"
  version "0.22.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/crcbl/releases/download/v0.22.0/crcbl-v0.22.0-aarch64-apple-darwin.tar.gz"
    sha256 "9c73522c4e69e5ca6569ae7dfd688ed5e9a5796190554333a3fbd5f3b1479a07"
  end
  on_intel do
    url "https://github.com/kryptic-sh/crcbl/releases/download/v0.22.0/crcbl-v0.22.0-x86_64-apple-darwin.tar.gz"
    sha256 "0fef63b69295f7fd5ffd1b52cb369d29b201907d29d4b81ce8fd3dbbbb3c963e"
  end

  def install
    bin.install "crcbl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crcbl --version")
  end
end
