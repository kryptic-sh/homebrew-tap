# Auto-generated. Source: https://github.com/kryptic-sh/gpur
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/gpur.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Gpur < Formula
  desc "btop-style GPU monitor TUI — NVIDIA, AMD, Intel, Apple Silicon"
  homepage "https://github.com/kryptic-sh/gpur"
  version "0.13.9"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.13.9/gpur-v0.13.9-aarch64-apple-darwin.tar.gz"
    sha256 "ecd2686b07193f8cd44be15016dc9aa10fe3e756ec6a60ef9c8d87f41f97a955"
  end
  on_intel do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.13.9/gpur-v0.13.9-x86_64-apple-darwin.tar.gz"
    sha256 "6bd4f3392d56635560848f2199f08f2fd7a3df6344c2838bf50997d16277991e"
  end

  def install
    bin.install "gpur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpur --version")
  end
end
