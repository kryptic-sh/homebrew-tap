# Auto-generated. Source: https://github.com/kryptic-sh/hudr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hudr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hudr < Formula
  desc "Fast (<2 ms), zero-fork, cross-platform LLM statusline renderer in Rust"
  homepage "https://github.com/kryptic-sh/hudr"
  version "0.2.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.2.0/hudr-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "f437cdde2d44edad8748529b7d9b6c54be6bc5c60d39122852ad125c4d74bd29"
  end
  on_intel do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.2.0/hudr-v0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "57cc1ad161a7fa6f2f91ddda02f85a1464e73c38bd471e8c188317992812b777"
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
