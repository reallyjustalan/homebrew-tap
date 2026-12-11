cask "notchodoro" do
  version "1.0"
  sha256 "16dda55663ce072a22d2de336a8c3b61848d110aa7061d02219915b468c2405b"

  url "https://github.com/reallyjustalan/notchodoro/releases/download/v#{version}/Notchodoro-#{version}.zip"
  name "Notchodoro"
  desc "Menu bar pomodoro timer that draws a progress line around the MacBook notch"
  homepage "https://github.com/reallyjustalan/notchodoro"

  depends_on macos: ">= :ventura"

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
