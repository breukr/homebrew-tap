cask "shotbolt" do
  version "1.5.6"
  sha256 "8140667f9406b612676e0558b6cdea67bec62ebdf16a3ed2a6f03626ee405f73"

  url "https://github.com/breukr/shotbolt-releases/releases/download/v#{version}/Shotbolt-#{version}.dmg"
  name "Shotbolt"
  desc "Screenshot and screen recording app"
  homepage "https://shotbolt.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Shotbolt.app"

  uninstall quit: "nl.breukr.shotbolt"

  zap trash: [
    "~/Library/Application Support/Shotbolt",
    "~/Library/Caches/nl.breukr.shotbolt",
    "~/Library/HTTPStorages/nl.breukr.shotbolt",
    "~/Library/Preferences/nl.breukr.shotbolt.plist",
    "~/Library/Saved Application State/nl.breukr.shotbolt.savedState",
  ]
end
