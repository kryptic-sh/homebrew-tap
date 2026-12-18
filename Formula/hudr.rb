# Auto-generated. Source: https://github.com/kryptic-sh/hudr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hudr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hudr < Formula
  desc "Fast (<2 ms), zero-fork, cross-platform LLM statusline renderer in Rust"
  homepage "https://github.com/kryptic-sh/hudr"
  version "0.5.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.5.0/hudr-v0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "a97432695134cd0c461ab08c5cc5ef7a7aa58bbe19ff48044749df9eeffd0892"
  else
    url "https://github.com/kryptic-sh/hudr/releases/download/v0.5.0/hudr-v0.5.0-x86_64-apple-darwin.tar.gz"
    sha256 "bbb205b632791826c18566165fdb4adbec920cf98547d38656627fe0fdd796e3"
  end

  def install
    bin.install "hudr"
    # Default shells and shell_parameter_format: bash, zsh and fish, with the
    # shell name appended: `hudr --completions bash|zsh|fish`.
    generate_completions_from_executable(bin/"hudr", "--completions")
    (man1/"hudr.1").write Utils.safe_popen_read(bin/"hudr", "--man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hudr --version")
    assert_equal "\n", pipe_output("#{bin}/hudr --color never", "{}")
  end
end
