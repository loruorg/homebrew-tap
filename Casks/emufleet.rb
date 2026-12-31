cask "emufleet" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "642b3f8e41dc3d6e569782c6db928c7871091d732c7a21b47fc8cde20f177ad5",
         intel: "df161b9ecdb8575a06f1aa7577d658962c7fe35ab591faaf35984da9fee2055f"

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
