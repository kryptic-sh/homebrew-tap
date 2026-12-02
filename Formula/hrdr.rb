# Auto-generated. Source: https://github.com/kryptic-sh/hrdr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hrdr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hrdr < Formula
  desc "herder — fast, agentic coding harness for OpenAI-compatible models"
  homepage "https://github.com/kryptic-sh/hrdr"
  version "0.20.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/hrdr/releases/download/v0.20.0/hrdr-v0.20.0-aarch64-apple-darwin.tar.gz"
    sha256 "aa20a6f421ade7d8f97bfcb273e5a6876c6f01f38a8a98b8f1d2509e6bc4e758"
  end
  on_intel do
    url "https://github.com/kryptic-sh/hrdr/releases/download/v0.20.0/hrdr-v0.20.0-x86_64-apple-darwin.tar.gz"
    sha256 "deec8b72cd90fab7e0402b3c32f60600ea63dfd758c8bbeba1258a86f8dd8e7f"
  end

  def install
    bin.install "hrdr"
    # Default shell_parameter_format appends the shell name:
    # `hrdr --completions bash|zsh|fish`.
    generate_completions_from_executable(bin/"hrdr", "--completions",
                                         shells: [:bash, :zsh, :fish])
    (man1/"hrdr.1").write Utils.safe_popen_read(bin/"hrdr", "--man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hrdr --version")
  end
end
