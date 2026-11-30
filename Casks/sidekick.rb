cask "sidekick" do
  version "1.0,5"
  sha256 "74ac53a966df7a75a86dc348dff5af0ea48f6c7b0fe0ee719f833f03f63f264d"

  url "https://github.com/meSingh/sidekick-app/releases/download/v#{version.csv.first}-#{version.csv.second}/Sidekick-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Sidekick"
  desc "Floating to-do list for Google Tasks"
  homepage "https://heysidekick.app/"

  livecheck do
    url "https://heysidekick.app/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Sidekick.app"

  zap trash: [
    "~/Library/Containers/app.heysidekick",
    "~/Library/Preferences/app.heysidekick.plist",
  ]
end
