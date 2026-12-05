cask "swapbolt" do
  version "1.0.0"
  sha256 "351435062ee3d5b80308922020135b7b3faedb7f17815bb6d994c05360e6c497"

  url "https://github.com/breukr/swapbolt-releases/releases/download/v#{version}/Swapbolt-#{version}.dmg"
  name "Swapbolt"
  desc "Window switcher"
  homepage "https://swapbolt.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Swapbolt.app"

  uninstall quit: "nl.breukr.swapbolt"

  zap trash: [
    "~/Library/Caches/nl.breukr.swapbolt",
    "~/Library/HTTPStorages/nl.breukr.swapbolt",
    "~/Library/Preferences/nl.breukr.swapbolt.plist",
  ]
end
