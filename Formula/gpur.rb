# Auto-generated. Source: https://github.com/kryptic-sh/gpur
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/gpur.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Gpur < Formula
  desc "btop-style GPU monitor TUI — NVIDIA, AMD, Intel, Apple Silicon"
  homepage "https://github.com/kryptic-sh/gpur"
  version "0.14.1"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.14.1/gpur-v0.14.1-aarch64-apple-darwin.tar.gz"
    sha256 "eafcc94f3d99cbcc06c41b967cfaa1559eac729fdd22e2635a350465768c99c9"
  end
  on_intel do
    url "https://github.com/kryptic-sh/gpur/releases/download/v0.14.1/gpur-v0.14.1-x86_64-apple-darwin.tar.gz"
    sha256 "697a0df602ecbe79cc39d47fc951dfb5a22917744f95c2e1bdda977947f76bf7"
  end

  def install
    bin.install "gpur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpur --version")
  end
end
