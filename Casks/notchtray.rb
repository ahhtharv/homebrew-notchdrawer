cask "notchtray" do
  version "1.0.0-beta.1"
  sha256 "7ee377bb669f524c747e814d4faa2eb06e11428e690afbe80102b55b66296119"

  url "https://github.com/ahhtharv/NotchTray/releases/download/v#{version}/NotchTray-1.0.0.dmg"
  name "NotchTray"
  desc "Ephemeral file shelf tucked into your MacBook notch"
  homepage "https://github.com/ahhtharv/NotchTray"

  depends_on macos: ">= :sonoma"

  app "NotchTray.app"

  uninstall quit: "com.notchtray.app"

  # Clears macOS's download warning automatically for free, open-source builds.
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/NotchTray.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.notchtray.app.plist",
  ]
end
