cask "canopy" do
  version "0.1.14"
  sha256 "f849c288f1194500a1b7e4ba224fa70a051c5a581d3ebe2abbb72b7117b79f3c"

  url "https://downloads.bagelmade.com/v#{version}/Canopy-#{version}-arm64.pkg"
  name "Canopy by BagelMade"
  desc "Encrypted wireless virtual microphone, 60 FPS Mac display viewer, and voice companion for iOS & macOS"
  homepage "https://bagelmade.com/canopy/"

  depends_on macos: ">= :golden_gate"
  depends_on arch: :arm64

  pkg "Canopy-#{version}-arm64.pkg"

  uninstall pkgutil: [
    "com.bagelmade.canopy.mac.app",
    "com.bagelmade.canopy.mac.hal",
  ]

  caveats <<~EOS
    Quit Canopy and finish any calls before installing. The installer needs
    administrator approval and restarts Mac audio to load Canopy Virtual Mic.
    Moving from 0.1.12 or earlier? Disable the old login item first, then
    open Canopy, grant permissions and pair your iPhone again.
  EOS

  zap trash: [
    "~/Library/Application Support/com.bagelmade.canopy.mac",
    "~/Library/Preferences/com.bagelmade.canopy.mac.plist",
  ]
end
