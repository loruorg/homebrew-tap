cask "emufleet" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "f844166eacc64ed5ba2aa4fc67e4722c49d10f61395befef59099184de047022",
         intel: "1787b396b3241afce44da33a0912b263999b9b42be3c8b0a57809deadea7205d"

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
  binary "#{appdir}/EmuFleet.app/Contents/MacOS/emufleet-mcp", target: "emufleet"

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
