cask "cotorra" do
  version "0.1.3"
  sha256 "87164fd9befce28b0b151890bbe67423d043c8bf0b0a7222d0fba080a47dce95"

  url "https://github.com/realed11/cotorra/releases/download/v#{version}/Cotorra_#{version}_aarch64.dmg"
  name "Cotorra"
  desc "Local voice dictation with your own vocabulary"
  homepage "https://github.com/realed11/cotorra"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Cotorra.app"

  zap trash: [
    "~/Library/Application Support/dev.cotorra.app",
    "~/Library/Caches/dev.cotorra.app",
    "~/Library/Logs/dev.cotorra.app",
    "~/Library/Preferences/dev.cotorra.app.plist",
    "~/Library/WebKit/dev.cotorra.app",
  ]
end
