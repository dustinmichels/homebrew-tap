cask "screenie" do
  version "0.1.4"
  sha256 "e13eb3b2454b1a97f7002e963a2c56c62bdaafd4c88dcf59c700cedb0b38eef1"

  url "https://github.com/dustinmichels/screenie/releases/download/v#{version}/Screenie.dmg"
  name "Screenie"
  desc "Menu bar list of recent screenshots"
  homepage "https://github.com/dustinmichels/screenie"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Screenie.app"

  uninstall quit: "com.dustinmichels.Screenie"

  zap trash: "~/Library/Preferences/com.dustinmichels.Screenie.plist"
end
