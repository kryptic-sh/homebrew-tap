# Auto-generated. Source: https://github.com/kryptic-sh/hudr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hudr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hudr < Formula
  desc "Fast (<2 ms), zero-fork, cross-platform LLM statusline renderer in Rust"
  homepage "https://github.com/kryptic-sh/hudr"
  version "0.2.1"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.2.1/hudr-v0.2.1-aarch64-apple-darwin.tar.gz"
    sha256 "4c12df32bc4cec560fde85a2e0b35b38051f1c1648350dee0dab414901e95374"
  end
  on_intel do
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.2.1/hudr-v0.2.1-x86_64-apple-darwin.tar.gz"
    sha256 "8cf36df49c785aeee484eb5003b32115f13b194c62200238cd3324fda2ae99aa"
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
