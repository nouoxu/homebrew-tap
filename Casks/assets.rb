cask "assets" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "84dfca8ee5495d44b26ee7fcd405129be647f036d0539378cbb9363c667ebbf1",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/nouoxu/assets/releases/download/v#{version}/Assets-#{version}-macos-#{arch}.dmg"
  name "Xu App Store"
  desc "Xu App Store with bundled shared fonts, skins, unified system config & brand assets"
  homepage "https://assets.xulang.org"

  app "Assets.app"
  binary "#{appdir}/Assets.app/Contents/MacOS/assets"

  zap trash: [
    "~/Library/Caches/Xu/store_catalog.xun",
    "~/.config/xu/store.xun",
    "~/.config/xu/store_installed.xun",
  ]
end
