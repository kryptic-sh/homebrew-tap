# Auto-generated. Source: https://github.com/kryptic-sh/hudr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hudr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hudr < Formula
  desc "Fast (<2 ms), zero-fork, cross-platform LLM statusline renderer in Rust"
  homepage "https://github.com/kryptic-sh/hudr"
  version "0.4.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.4.0/hudr-v0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "d10479ff8d65f1041e1d5807c0ca68c3f6b3b955ad9ad9d5df5a3059d6f8375b"
  end
  on_intel do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.4.0/hudr-v0.4.0-x86_64-apple-darwin.tar.gz"
    sha256 "1855532893b6d57aaf51cc74012ea461e8f4e3a75719675c6042b8c30ca3ca76"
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
