cask "assets" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "6999b1414481a04738b2670dca150f5424e0bfc81e7fc768a28a766036d41061",
         intel: "e6bb62d82b63f0e6c999428af64064270f2c888dafb887924690214717c74e90"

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
