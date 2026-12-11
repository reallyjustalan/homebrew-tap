cask "notchodoro" do
  version "2.2"
  sha256 "0b1319ddc82ef32216fa8880da41bc2cbfbfe88f09e2943f02eeff85b2c2cb97"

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
