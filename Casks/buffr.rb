cask "buffr" do
  version "0.15.0"
  sha256 "d877e29ef28fa098eff727b08f37a76fc69fbc5d81c027f5036265a1ada41d2d"

  url "https://github.com/kryptic-sh/buffr/releases/download/v#{version}/buffr-#{version}-arm64.dmg"
  name "buffr"
  desc "Vim-inspired, GPU-accelerated web browser built on CEF"
  homepage "https://www.kryptic.sh/projects/buffr/"

  depends_on macos: :ventura, arch: :arm64

  app "Buffr.app"
  manpage "#{appdir}/Buffr.app/Contents/Resources/man/buffr.1"
  bash_completion "#{appdir}/Buffr.app/Contents/Resources/completions/buffr.bash"
  zsh_completion "#{appdir}/Buffr.app/Contents/Resources/completions/_buffr"
  fish_completion "#{appdir}/Buffr.app/Contents/Resources/completions/buffr.fish"

  zap trash: [
    "~/.cache/buffr",
    "~/.config/buffr",
    "~/.local/share/buffr",
  ]
end
