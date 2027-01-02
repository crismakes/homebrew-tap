cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.26.1"
  sha256 arm:   "107399f1ed95a6618aa046c25ea643e6f05a31aaeaf5e391965f1d10cd2400e2",
         intel: "d73fed6cf88680e7ada3d8e339e538c07e9b88b37051d6ab93b09b6e9019b962"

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
