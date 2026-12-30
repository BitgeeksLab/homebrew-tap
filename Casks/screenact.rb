cask "screenact" do
  version "1.2.6,95"
  sha256 "9aaa823a749907aac86d8508bbf400600046fbe52ca7d079da336daa289f8c56"

  url "https://screenact.app/download/ScreenAct-#{version.csv.first}-#{version.csv.second}.dmg"
  name "ScreenAct"
  desc "Share one window in meetings and switch what it shows"
  homepage "https://screenact.app/"

  livecheck do
    url "https://screenact.app/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Screenact.app"

  uninstall quit: "org.bitgeeks.Screenact"
end
