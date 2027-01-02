cask "assets" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "467490f5e66425a3cfb69ed8f65be51630ee23f86072b3045d5cda596f485318",
         intel: "ee68fa2e3541d919b0fbe7655781ff25037a34dcb47d39863b392ec6463598d2"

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
