# Homebrew cask for the norc-desktop GUI (Tauri app, built from apps/desktop).
#
# Releases live in norcapp/norc-desktop (tag v<version>). The dmg is Apple Silicon only.
cask "norc-desktop" do
  version "0.4.3"
  sha256 "22a03fff61d3973a02fadbe817b6238aaa9be6236595d216140ebf7c1a83cf3f"

  url "https://github.com/norcapp/norc-desktop/releases/download/v#{version}/norc_#{version}_aarch64.dmg"
  name "norc"
  desc "GUI for norc's cron job scheduler"
  homepage "https://norc.app/"

  # 0.4.2+ updates itself in-app; Homebrew checks the installed version instead of reinstalling.
  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "norc.app"

  uninstall quit: "dev.norc.desktop"

  zap trash: [
    "~/Library/Application Support/dev.norc.desktop",
    "~/Library/Caches/dev.norc.desktop",
    "~/Library/Saved Application State/dev.norc.desktop.savedState",
  ]
end
