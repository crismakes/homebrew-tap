cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.25.0"
  sha256 arm:   "32e870dae836cc1d805a7ae02476d942d388604944f708ff354684f0c48d2f74",
         intel: "df2b545ec04dc6db83cde6307bd1a7f712d02211c86d290c0d5360dc7e0c2884"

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
