cask "jeonsa" do
  version "0.2.0"
  sha256 "309e1ab20c41e5e390a19f7fa71401dc6104b7bbc4a093f664754f29fbc0d021"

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
