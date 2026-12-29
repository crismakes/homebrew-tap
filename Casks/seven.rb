cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.24.1"
  sha256 arm:   "497f2fc5e6b00d8c47d187e971de676e8c980ddd7773bbbef3e7a0787b22d57f",
         intel: "84bb0afa5cc3fdb20fab36254db6654c00c98ae2be0fd4dc8a624040d8d9dd4d"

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
