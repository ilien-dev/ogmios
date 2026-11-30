# Homebrew cask, tapped straight from this repository:
#   brew tap illien-dev/ogmios https://github.com/illien-dev/ogmios
#   brew install --cask ogmios
# It always installs the latest release; after that the app updates itself.
cask "ogmios" do
  version :latest
  sha256 :no_check

  url "https://github.com/illien-dev/ogmios/releases/latest/download/Ogmios_aarch64.dmg"
  name "Ogmios"
  desc "Speak English, get feedback at the end"
  homepage "https://github.com/illien-dev/ogmios"

  auto_updates true
  depends_on macos: ">= :big_sur"
  depends_on arch: :arm64

  app "Ogmios.app"

  # The app is ad-hoc signed, not notarised: without this macOS refuses to
  # open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Ogmios.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.illien.ogmios",
    "~/Library/Caches/dev.illien.ogmios",
    "~/Library/WebKit/dev.illien.ogmios",
  ]
end
