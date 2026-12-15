cask "twodots" do
  version "0.3.0"
  sha256 "0b7137e4b540ad32f501744c389ab983f1540dbcad7501c665706c8521af7f2a"

  url "https://github.com/Dharma-09/studionine/releases/download/twodots-v#{version}/TwoDots-#{version}.dmg"
  name "TwoDots"
  desc "Notch app for music, calendar, tasks, timers, notifications and files"
  homepage "https://getstudionine.com/app.html?id=notch"

  # This tap has moved to dharma-09/studionine and gets no new versions.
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
    This tap has moved. For updates, switch to the studio nine tap:
      brew untap dharma-09/twodots
      brew tap dharma-09/studionine https://github.com/Dharma-09/studionine
      brew install --cask dharma-09/studionine/twodots

    TwoDots is free for 7 days, then US$2.99 once.
    It lives in the notch at the top of the screen and has no Dock icon.

    TwoDots is not notarised by Apple yet, so macOS may block it without a word.
    If it does not appear, open it once, then go to System Settings >
    Privacy & Security and click Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine /Applications/TwoDots.app
      open /Applications/TwoDots.app
  EOS
end
