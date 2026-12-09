cask "jeonsa" do
  version "0.3.0"
  sha256 "0ec51243db6b0e5c2292c02e5c41610c037fc5ee3605f6ba9107a74c339938d9"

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
