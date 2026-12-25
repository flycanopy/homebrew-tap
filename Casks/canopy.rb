cask "canopy" do
  version "1.0.0"
  sha256 "4a06d34b8f58f7752df347d4830f4e1257c387e9c94848fbdac05d337848ad8e"

  url "https://downloads.flycanopy.app/v#{version}/Canopy-#{version}-arm64.dmg"
  name "Canopy"
  desc "Encrypted wireless virtual microphone, 60 FPS Mac display viewer, and voice companion for iOS & macOS"
  homepage "https://flycanopy.app"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Canopy.app"

  caveats <<~EOS
    Open Canopy.app to run the guided setup assistant:
      1. Click "Install Driver" once to register the Canopy Virtual Mic CoreAudio HAL driver.
      2. Grant Screen Recording and Accessibility permissions.
      3. Pair your iPhone using the 6-digit one-time code or QR code.
  EOS

  zap trash: [
    "~/Library/Application Support/Canopy",
    "~/Library/Preferences/com.masonhuemmer.canopy.mac.plist",
  ]
end
