cask "cotorra" do
  version "0.1.5"
  sha256 "0fc4f5569c440b7d5f5f7a750c5239f8ecc068f47834357e308435d1b50725b0"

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
