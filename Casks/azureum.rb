cask "azureum" do
  version "2.5"
  sha256 "9c005d11ba031b5ef49917186e0145caa795509312b566f4292906059ef00f66"

  url "https://azureum.de/files/Azureum#{version}.zip"
  name "Azureum"
  desc "Globus und Karte mit freien Geodaten"
  homepage "https://azureum.de/"

  livecheck do
    url "https://azureum.de/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Azureum.app"

  zap trash: [
    "~/Library/Application Support/de.azureum.app",
    "~/Library/Caches/de.azureum.app",
    "~/Library/HTTPStorages/de.azureum.app",
    "~/Library/Preferences/de.azureum.app.plist",
    "~/Library/Saved Application State/de.azureum.app.savedState",
  ]
end
