# Auto-generated. Source: https://github.com/kryptic-sh/hudr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hudr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hudr < Formula
  desc "Fast (<2 ms), zero-fork, cross-platform LLM statusline renderer in Rust"
  homepage "https://github.com/kryptic-sh/hudr"
  version "0.3.1"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.3.1/hudr-v0.3.1-aarch64-apple-darwin.tar.gz"
    sha256 "10c8182c5d887b047b88feb7e106a641c236e379dfc7105a33bf294efc31c194"
  end
  on_intel do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.3.1/hudr-v0.3.1-x86_64-apple-darwin.tar.gz"
    sha256 "161353483b48ac7e801f98dd02aa895c6a6aafba010a869b4d5e9bfe3b7d3088"
  end

  def install
    bin.install "hudr"
    # Default shell_parameter_format appends the shell name:
    # `hudr --completions bash|zsh|fish`.
    generate_completions_from_executable(bin/"hudr", "--completions",
                                         shells: [:bash, :zsh, :fish])
    (man1/"hudr.1").write Utils.safe_popen_read(bin/"hudr", "--man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hudr --version")
    assert_equal "\n", pipe_output("#{bin}/hudr --color never", "{}")
  end
end
