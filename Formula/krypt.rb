# Auto-generated. Source: https://github.com/kryptic-sh/krypt
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/krypt.rb.in` in the upstream repo and
# let `.github/workflows/release.yml` rebuild on the next release.
class Krypt < Formula
  desc "Cross-platform dotfiles manager. Rust binary. Config-driven."
  homepage "https://github.com/kryptic-sh/krypt"
  version "0.7.0"
  license "MIT"

  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the URLs
  # stay outside `on_macos`; `depends_on :macos` keeps it macOS-only.
  depends_on :macos

  on_arm do
    url "https://github.com/kryptic-sh/krypt/releases/download/v0.7.0/krypt-v0.7.0-aarch64-apple-darwin.tar.gz"
    sha256 "bf2fa7f66518b39a968a1a5f4aeb24aa73cffa14366ce28e62b760c468516a1f"
  end
  on_intel do
    url "https://github.com/kryptic-sh/krypt/releases/download/v0.7.0/krypt-v0.7.0-x86_64-apple-darwin.tar.gz"
    sha256 "86d78472f50a90ee826e0f7aba3347002ea76c56332846d48b556692915a013f"
  end

  def install
    bin.install "krypt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/krypt --version")
  end
end
