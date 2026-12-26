cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.23.0"
  sha256 arm:   "4deee6c79994cd43f82add127f37bd28f43048005d745bef1c897d16caeff045",
         intel: "1a3ebb19dfed5017138dc568b25fbf24beee19bf3632ebfa70a55cd197c99ccf"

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
