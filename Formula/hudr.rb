# Auto-generated. Source: https://github.com/kryptic-sh/hudr
# Edits made directly to this file in the tap will be overwritten on the
# next tag — change `pkg/homebrew/hudr.rb.in` in the upstream repo and
# let `.github/workflows/ci.yml` rebuild on the next release.
class Hudr < Formula
  desc "Fast, zero-fork, cross-platform statusline renderer for LLM tools"
  homepage "https://www.kryptic.sh/projects/hudr/"
  # Homebrew loads each formula for every OS and architecture when it taps
  # the tap, and refuses the whole tap if one has no URL there, so the one
  # URL stays outside any OS or CPU branch; the `depends_on` lines below keep
  # it to Apple Silicon macOS.
  url "https://github.com/kryptic-sh/hudr/releases/download/v0.6.0/hudr-v0.6.0-aarch64-apple-darwin.tar.gz"
  version "0.6.0"
  sha256 "dad96a56135cad18dd410c037b2e720603445606097099bbcddd4c24f9c30925"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hudr"
    # Default shells and shell_parameter_format: bash, zsh and fish, with the
    # shell name appended: `hudr --completions bash|zsh|fish`.
    generate_completions_from_executable(bin/"hudr", "--completions")
    [bash_completion/"hudr", zsh_completion/"_hudr", fish_completion/"hudr.fish"].each do |file|
      raise "#{file} is empty" unless file.size?
    end
    # A page for hudr and one for each subcommand.
    man_dir = buildpath/"man-dir"
    man_dir.mkpath
    system bin/"hudr", "--man-dir", man_dir
    raise "hudr: --man-dir wrote no hudr.1" unless (man_dir/"hudr.1").size?

    man_dir.children.each do |page|
      is_page = page.extname == ".1" && page.file? && !page.symlink? && page.size?
      raise "hudr: --man-dir wrote '#{page.basename}', which is not a man page" unless is_page
    end
    man1.install man_dir.children
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hudr --version")
    assert_equal "\n", pipe_output("#{bin}/hudr --color never", "{}")
  end
end
