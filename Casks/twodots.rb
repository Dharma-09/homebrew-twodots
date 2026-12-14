cask "twodots" do
  version "0.1.6"
  sha256 "833e8cde4eabea461194f6bb6fcce262ff6eb175ebf966d05da2b02d5761219e"

  url "https://github.com/Dharma-09/homebrew-twodots/releases/download/v#{version}/TwoDots-#{version}.dmg"
  name "TwoDots"
  desc "Notch app for music, calendar, tasks, timers, notifications and files"
  homepage "https://studionine.pages.dev/app.html?id=notch"

  # Each version's installer is a release of this tap.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "TwoDots.app"

  uninstall quit: "com.studionine.twodots"

  zap trash: [
    "~/.twodots",
    "~/Library/Application Support/TwoDots",
    "~/Library/Caches/com.studionine.twodots",
    "~/Library/Preferences/com.studionine.twodots.plist",
    "~/Library/WebKit/com.studionine.twodots",
  ]

  caveats <<~EOS
    TwoDots is free for one day, then US$2.99 once.
    It lives in the notch at the top of the screen and has no Dock icon.

    TwoDots is not notarised by Apple yet, so macOS may block it without a word.
    If it does not appear, open it once, then go to System Settings >
    Privacy & Security and click Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine /Applications/TwoDots.app
      open /Applications/TwoDots.app
  EOS
end
