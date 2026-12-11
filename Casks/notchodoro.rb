cask "notchodoro" do
  version "2.3"
  sha256 "d798b1ada761cdfed43a33b7635573ed51184198477ea271347c3aae656352c7"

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
