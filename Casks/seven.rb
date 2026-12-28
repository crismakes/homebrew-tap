cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.24.0"
  sha256 arm:   "8efeac73c5400ea8eefa56103213521180029b015fe7111d52d76b07820e99f4",
         intel: "8f29dbf4d8e7b1b352319db4431f0773de19adf83cb3c20fdb4d71aaf9bd1ee4"

  url "https://github.com/crismakes/Seven/releases/download/v#{version}/Seven-#{version}-#{arch}.dmg"
  name "Seven"
  desc "Native macOS menu bar app for AI translation, screenshot annotation, and OCR"
  homepage "https://github.com/crismakes/Seven"

  livecheck do
    url "https://raw.githubusercontent.com/crismakes/Seven/main/appcast-#{arch}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Seven.app"

  zap trash: [
    "~/Library/Application Support/Seven",
    "~/Library/Caches/com.crissun.seven",
    "~/Library/HTTPStorages/com.crissun.seven",
    "~/Library/Preferences/com.crissun.seven.plist",
  ]
end
