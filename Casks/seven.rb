cask "seven" do
  arch arm: "arm64", intel: "x86_64"

  version "0.25.1"
  sha256 arm:   "6e4c6dcd4c6af91cccde6bfbbec0665f299d0954afcf6fa60df1d170a840afc3",
         intel: "cf4818764406dca73cbd02edc1cfb98df496afd1478a4966aedb17fddf15655e"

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
