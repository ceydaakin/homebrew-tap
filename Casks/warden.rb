cask "warden" do
  version "0.2.0"
  sha256 "9728308323e39d6aafb996350b31d93ff33acaac43358711e2697dfddedd392f"

  url "https://github.com/ceydaakin/warden/releases/download/v#{version}/warden-v#{version}-macos.zip"
  name "Warden"
  desc "Mac cleaner that knows what is running"
  homepage "https://github.com/ceydaakin/warden"

  depends_on macos: ">= :ventura"

  app "Warden.app"
  binary "#{appdir}/Warden.app/Contents/Resources/warden"

  # The app is ad-hoc signed, not notarized; clear the download quarantine so
  # Gatekeeper lets it open.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Warden.app"]
  end

  uninstall launchctl: "io.github.ceydaakin.warden",
            quit:      "io.github.ceydaakin.warden.app",
            delete:    "~/Library/LaunchAgents/io.github.ceydaakin.warden.plist"

  zap trash: [
    "~/Library/Application Support/warden",
    "~/Library/Logs/warden",
  ]
end
