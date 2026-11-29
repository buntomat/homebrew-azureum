cask "azureum" do
  version "2.1"
  sha256 "84060ff1153241f9cbfe64d0a60feaeb52e0c2a112100b0458995398479c783b"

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
