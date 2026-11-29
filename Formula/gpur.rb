# Auto-generated. Source: https://github.com/kryptic-sh/gpur
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/gpur.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Gpur < Formula
  desc "btop-style GPU monitor TUI — NVIDIA, AMD, Intel, Apple Silicon"
  homepage "https://github.com/kryptic-sh/gpur"
  version "0.13.8"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.13.8/gpur-v0.13.8-aarch64-apple-darwin.tar.gz"
    sha256 "b44792f49747e3f90e6038176b9043e4d0641345757a11998ecfc4c792da9aff"
  end
  on_intel do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.13.8/gpur-v0.13.8-x86_64-apple-darwin.tar.gz"
    sha256 "573a4ba451da5189ef740545e253451b12b3437ba1a077b33e33e869535717eb"
  end

  def install
    bin.install "gpur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpur --version")
  end
end
