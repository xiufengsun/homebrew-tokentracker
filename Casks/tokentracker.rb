cask "tokentracker" do
  version "1.5.57"
  sha256 "1b44d0ee5bf1bea01cd402e95ec56ca59922da904dc319ae7dfbac5a3dff9489"

  url "https://github.com/xiufengsun/TokenTracker/releases/download/v#{version}/TokenTrackerBar.dmg"
  name "TokenTracker"
  desc "Local-first AI token usage tracker menu bar app"
  homepage "https://github.com/xiufengsun/TokenTracker"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "TokenTracker.app"

  uninstall quit: "com.tokentracker.bar"

  zap trash: [
    "~/.tokentracker",
    "~/Library/Application Support/TokenTrackerBar",
    "~/Library/Caches/me.rynn.TokenTrackerBar",
    "~/Library/Preferences/me.rynn.TokenTrackerBar.plist",
    "~/Library/Saved Application State/me.rynn.TokenTrackerBar.savedState",
  ]
end
