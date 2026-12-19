cask "emufleet" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "55a0609c45ecf8eaa47f94090ae43e4560d849d4a946bc13a9ddf48323567537",
         intel: "0c97f08a0249fa96d0da07453ebdbc597b35b17d4e62ae9760849844a78e6f5e"

  url "https://github.com/loruorg/emufleet/releases/download/v#{version}/EmuFleet_#{version}_#{arch}.dmg"
  name "EmuFleet"
  desc "Android emulator manager"
  homepage "https://emufleet.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "EmuFleet.app"
  binary "#{appdir}/EmuFleet.app/Contents/MacOS/emufleet-mcp"

  zap trash: [
    "~/Library/Application Support/com.emufleet.desktop",
    "~/Library/Application Support/emufleet",
    "~/Library/Caches/com.emufleet.desktop",
    "~/Library/Caches/emufleet",
    "~/Library/HTTPStorages/com.emufleet.desktop",
    "~/Library/Logs/com.emufleet.desktop",
    "~/Library/Preferences/com.emufleet.desktop.plist",
    "~/Library/Saved Application State/com.emufleet.desktop.savedState",
    "~/Library/WebKit/com.emufleet.desktop",
  ]
end
