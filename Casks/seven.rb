cask "seven" do
  version "0.16.9"
  sha256 "cfaff23a55d969e35ec535a40772314968afc8c18ce5cd1d8b0c526415139c88"

  url "https://github.com/crismakes/Seven/releases/download/v#{version}/Seven-#{version}.dmg"
  name "Seven"
  desc "Native macOS menu bar app for AI translation, screenshot annotation, and OCR"
  homepage "https://github.com/crismakes/Seven"

  livecheck do
    url "https://raw.githubusercontent.com/crismakes/Seven/main/appcast.xml"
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
