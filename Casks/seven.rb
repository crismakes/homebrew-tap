cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.0"
  sha256 arm:   "3dfe172981d5b110499c978b77f8784262c48f95ece1dbcf86b58d5f0b5a57da",
         intel: "c4f3d0393b73b4a9f8ba26ac9bd9083ffdbaa25fb8927c98db13ea1a3d451209"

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
