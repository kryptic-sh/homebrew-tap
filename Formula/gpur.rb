# Auto-generated. Source: https://github.com/kryptic-sh/gpur
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/gpur.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Gpur < Formula
  desc "btop-style GPU monitor TUI — NVIDIA, AMD, Intel, Apple Silicon"
  homepage "https://github.com/kryptic-sh/gpur"
  version "0.14.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.14.0/gpur-v0.14.0-aarch64-apple-darwin.tar.gz"
    sha256 "8c6ec86f3fc2c6510c5b193a349c58c7555a285518bd5dd361df209eb30848cb"
  end
  on_intel do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.14.0/gpur-v0.14.0-x86_64-apple-darwin.tar.gz"
    sha256 "30eac6f2756c9fc7c70d54adce67f32341cddd6c4fe8a4403f640478c90e08b4"
  end

  def install
    bin.install "gpur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpur --version")
  end
end
