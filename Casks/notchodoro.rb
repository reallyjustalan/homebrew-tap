cask "notchodoro" do
  version "2.0"
  sha256 "798192f3f61e1fd0a40fab24b22409f6ea33ccbe5b7dbe0627d461596dcae867"

  url "https://github.com/reallyjustalan/notchodoro/releases/download/v#{version}/Notchodoro-#{version}.zip"
  name "Notchodoro"
  desc "Menu bar pomodoro timer that draws a progress line around the MacBook notch"
  homepage "https://github.com/reallyjustalan/notchodoro"

  depends_on macos: :ventura

  app "Notchodoro.app"

  uninstall quit: "com.alan.notchodoro"

  zap trash: [
    "~/Library/Application Support/Notchodoro",
    "~/Library/Preferences/com.alan.notchodoro.plist",
  ]

  caveats <<~EOS
    Notchodoro is not notarized yet. On first launch macOS will block it:
    open System Settings → Privacy & Security and click "Open Anyway", or run
      xattr -dr com.apple.quarantine #{appdir}/Notchodoro.app
  EOS
end
