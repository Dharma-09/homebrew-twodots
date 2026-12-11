cask "twodots" do
  version "0.1.5"
  sha256 "b19d34bb8c6b0b61f0cbe5e97cb1558d5c8266bbf78809969b5142cca78c7309"

  url "https://studionine.pages.dev/downloads/TwoDots-#{version}.dmg"
  name "TwoDots"
  desc "Notch app for music, calendar, tasks, timers, notifications and files"
  homepage "https://studionine.pages.dev/app.html?id=notch"

  # The site's TwoDots page names the current download.
  livecheck do
    url "https://studionine.pages.dev/app.js"
    regex(/TwoDots[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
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

    The first time you open it, macOS may say it cannot check TwoDots.
    Open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
