cask "assets" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "e18e27ddd5fe746f6ff50c68bbb2afed179cc51dd7b5bce46179136a5e9767d9",
         intel: "17848016a6ca743a5e594a2bb821228e6112310bcb50866f96f93f577db79ce2"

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
