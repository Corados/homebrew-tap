cask "jeonsa" do
  version "0.1.0"
  sha256 "7aa034e1384109b5b8a93a2e733bdc76a0439dbddf9279b14eb3152c18c1c7c5"

  url "https://github.com/Corados/jeonsa/releases/download/v#{version}/Jeonsa-macOS-arm64.zip"
  name "Jeonsa"
  desc "Always-on, on-device transcriber that writes daily Markdown files"
  homepage "https://github.com/Corados/jeonsa"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Jeonsa.app"

  zap trash: [
    "~/Library/Application Support/Jeonsa",
    "~/Library/Logs/Jeonsa.log",
    "~/Library/Preferences/local.jeonsa.plist",
  ]
end
