cask "tokentracker" do
  version "1.5.63"
  sha256 "6fd412bd81a562f7853ac59e80a219f926ccec18a482f3ab3bb1d5ff213e94cd"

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
