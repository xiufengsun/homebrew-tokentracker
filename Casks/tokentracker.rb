cask "tokentracker" do
  version "1.5.73"
  sha256 "c69bbdbe760c2adbe9b20bec6b3cfb1a9564c4b78c41b15f7e855a534db1b94e"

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
