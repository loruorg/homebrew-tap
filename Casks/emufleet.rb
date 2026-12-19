cask "emufleet" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "999b2fd50995f159c8c098bc6e1879afcfe0321ccc084aaed2c3c4dfe3d74476",
         intel: "af14d15853edf53f3b42b80a3b5afd1fb47d47f2014b3fef774bf59eca55379f"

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
