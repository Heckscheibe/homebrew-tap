cask "simple-simulator-manager" do
  version "1.6.0"
  auto_updates true
  sha256 "26c4d9a39e887067411db002d7e9cf48bba76e4e7c747bcf188e1826bbfeb27c"

  url "https://github.com/Heckscheibe/SimpleSimulatorManager/releases/download/v#{version}/SimulatorManager-#{version}.zip"
  name "Simple Simulator Manager"
  desc "Menu bar tool for inspecting and managing apps on Apple simulators"
  homepage "https://github.com/Heckscheibe/SimpleSimulatorManager"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Simulator Manager.app"
  binary "#{appdir}/Simulator Manager.app/Contents/Helpers/simple-simulator-mcp"

  zap trash: [
    "~/Library/Caches/com.nicolashiller.SimpleSimulatorManager",
    "~/Library/HTTPStorages/com.nicolashiller.SimpleSimulatorManager",
    "~/Library/Preferences/com.nicolashiller.SimpleSimulatorManager.plist",
    "~/Library/Preferences/SimulatorManager.plist",
  ]
end
