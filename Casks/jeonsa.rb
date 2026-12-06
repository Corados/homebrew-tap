cask "jeonsa" do
  version "0.1.0"
  sha256 "176a690989e366b66dd0cbd6d8e7fbb58bcd87e909478dfdeabfddf409b4b19f"

  url "https://github.com/Corados/jeonsa/releases/download/v#{version}/Jeonsa-macOS-arm64.zip"
  name "Jeonsa"
  desc "Always-on, on-device transcriber that writes conversations to daily Markdown files"
  homepage "https://github.com/Corados/jeonsa"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Jeonsa.app"

  zap trash: [
    "~/Library/Application Support/Jeonsa",
    "~/Library/Logs/Jeonsa.log",
    "~/Library/Preferences/local.jeonsa.plist",
  ]
end
