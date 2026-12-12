# Auto-generated. Source: https://github.com/kryptic-sh/grft
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/grft.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Grft < Formula
  desc "Git-compatible command line built on the grft libraries"
  homepage "https://github.com/kryptic-sh/grft"
  version "0.1.1"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/grft/releases/download/v0.1.1/grft-v0.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "9b3f48a42e01e4b709349f64b14a2853b17bc221de9f5e7ff3402edf7fb150aa"
  end
  on_intel do
    url "https://github.com/kryptic-sh/grft/releases/download/v0.1.1/grft-v0.1.1-x86_64-apple-darwin.tar.gz"
    sha256 "99aee7e138f26296a0d55e2549dc00f7870bfb341ee572233e1255b67a97d158"
  end

  # grft can be installed as `git`, but this formula installs it only as
  # `grft`, so it never shadows the git Homebrew or macOS provides.
  def install
    bin.install "grft"
  end

  def caveats
    <<~EOS
      grft is installed as `grft` only, never as `git`, so it never shadows
      the git on your system. To run it as git, link or alias it yourself.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grft --version")
  end
end
