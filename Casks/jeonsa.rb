cask "jeonsa" do
  version "0.3.1"
  sha256 "ebace2fd788db60e87292d13c08afc0bbbdf1ff9e45ffd3fba43ba7f56093b38"

  url "https://github.com/Corados/jeonsa/releases/download/v#{version}/Jeonsa-macOS-arm64.zip"
  name "Jeonsa"
  desc "Always-on, on-device transcriber that writes daily Markdown files"
  homepage "https://github.com/Corados/jeonsa"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Jeonsa.app"

  zap trash: [
    "~/Library/Application Support/Jeonsa",
    "~/Library/Caches/local.jeonsa",
    "~/Library/Logs/Jeonsa.log",
    "~/Library/Preferences/local.jeonsa.plist",
  ]
end
