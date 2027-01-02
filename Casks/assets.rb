cask "assets" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "bb64d6132a3f996169021b74de8cdc7ac357d4cc687161ffe1857b4f94cf61a7",
         intel: "a9db1473971cdae86b6aa43a44181f43dace82cbfa46b50fdad4bcb14191d70f"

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
