cask "azureum" do
  version "2.5.1"
  sha256 "7719e603cad4c5b928debe55f38582ecd18f8f1d8d596ac7208656769f0c297e"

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
