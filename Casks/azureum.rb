cask "azureum" do
  version "2.3"
  sha256 "980444e9ada0b897b68dccd857e37f4f663a159ce57d28f9fa28b108bf71ce7c"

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
