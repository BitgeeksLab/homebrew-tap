cask "screenact" do
  version "1.2.5,94"
  sha256 "1dab32caeb80b4768b8edbca1e007d3ff170266e98bae287d68af13269e161ef"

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
