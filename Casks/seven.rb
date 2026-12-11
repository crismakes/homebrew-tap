cask "seven" do
  version "0.20.0"
  sha256 "e67b538400e4a033d9b167380c94311edc216324197647c295e7c8db7b7725e0"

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
