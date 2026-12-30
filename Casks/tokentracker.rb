cask "tokentracker" do
  version "1.5.76"
  sha256 "fd2d2b7eaa1ed3c9caf26ba2f43d83c383dd3bdb2a145f19b45c124c45a69418"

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
