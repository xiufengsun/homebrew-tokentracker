cask "tokentracker" do
  version "1.5.72"
  sha256 "23a649a1ffebf08348176d9a5b2eb1b24f11bb39bb342a3fe1e395bf8c5a3ec2"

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
