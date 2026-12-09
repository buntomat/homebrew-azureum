cask "azureum" do
  version "2.4.2"
  sha256 "dce9e2b978ba174f7acabca747b0b4fb389a0fcea801df67c9fe08fd94606a66"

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
