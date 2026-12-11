# Auto-generated. Source: https://github.com/kryptic-sh/hudr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hudr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hudr < Formula
  desc "Fast (<2 ms), zero-fork, cross-platform LLM statusline renderer in Rust"
  homepage "https://github.com/kryptic-sh/hudr"
  version "0.4.1"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.4.1/hudr-v0.4.1-aarch64-apple-darwin.tar.gz"
    sha256 "e651648ec91f5eb11a1736bac55bff5300ce005a45dbce710412d9b82fc450ca"
  end
  on_intel do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.4.1/hudr-v0.4.1-x86_64-apple-darwin.tar.gz"
    sha256 "ace3002c04e5cc50e44dbf6e85c96378ac865995df7aabb8cf342923b51eee0a"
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
