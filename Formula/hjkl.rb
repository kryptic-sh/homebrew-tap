# Auto-generated. Source: https://github.com/kryptic-sh/hjkl
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hjkl.rb.in` in the upstream repo and
# let `.github/workflows/release.yml` rebuild on the next release.
class Hjkl < Formula
  desc "Vim-modal terminal editor: standalone TUI built on the hjkl engine"
  homepage "https://hjkl.kryptic.sh/"
  version "0.47.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/hjkl/releases/download/v0.47.0/hjkl-v0.47.0-aarch64-apple-darwin.tar.gz"
    sha256 "591a015dbd139911c60292379f0405f49652d14e59a70ed201592eb0038e4b4f"
  end
  on_intel do
    url "https://github.com/kryptic-sh/hjkl/releases/download/v0.47.0/hjkl-v0.47.0-x86_64-apple-darwin.tar.gz"
    sha256 "38780e3022add7ed8d56a138d8d4897929fbc73fa3b640d96f4805cfeb15560b"
  end

  def install
    bin.install "hjkl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hjkl --version")
  end
end
