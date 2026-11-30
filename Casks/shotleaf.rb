cask "shotleaf" do
  version "0.5.1"
  sha256 "c2bac1712e12c3ea2471bf5a239d48ae10f9518df519e0e922ef14e59ecccc2e"

  url "https://github.com/Syvyj/shotleaf/releases/download/v#{version}/Shotleaf.dmg"
  name "Shotleaf"
  desc "Screenshots, text from the screen, clipboard history and snippets"
  homepage "https://shotleaf.syvyj.dev/"

  # The app updates itself from its menu.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Shotleaf.app"

  zap trash: [
    "~/Library/Application Support/Shotleaf",
    "~/Library/Preferences/dev.syvyj.shotleaf.plist",
  ]

  caveats <<~EOS
    Shotleaf isn't notarised by Apple. On the first launch macOS refuses to open it:
    open System Settings → Privacy & Security and click "Open Anyway".
  EOS
end
