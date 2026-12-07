# Auto-generated. Source: https://github.com/kryptic-sh/gatr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/gatr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Gatr < Formula
  desc "Machine-wide readers/writer lock between heavy agent work and performance measurements"
  homepage "https://github.com/kryptic-sh/gatr"
  version "0.1.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/gatr/releases/download/v0.1.0/gatr-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "5d4c73a770a458e029cfa971b34e97e18232bdc718201fb3d52d2d9c32700bed"
  end
  on_intel do
    url "https://github.com/kryptic-sh/gatr/releases/download/v0.1.0/gatr-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "06a02beda5b1251956972fe560d1539e09e862b84e53637c0ef31c4babc9fe1c"
  end

  def install
    bin.install "gatr"
    # Default shell_parameter_format appends the shell name:
    # `gatr --completions bash|zsh|fish`.
    generate_completions_from_executable(bin/"gatr", "--completions",
                                         shells: [:bash, :zsh, :fish])
    (man1/"gatr.1").write Utils.safe_popen_read(bin/"gatr", "--man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gatr --version")
    # A job is registered while its command runs, in a state directory of
    # the test's own.
    ENV["GATR_DIR"] = (testpath/"gatr").to_s
    assert_match "jobs: 1 running", shell_output("#{bin}/gatr job -- #{bin}/gatr status")
    assert_match "jobs: 0 running", shell_output("#{bin}/gatr status")
  end
end
