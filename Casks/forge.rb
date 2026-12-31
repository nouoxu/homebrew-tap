cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.5"
  sha256 arm:   "5962248f6fb996692facfe6930ad9a48ddb230899aefb0e6663fb243e7e648ec",
         intel: "4169701ae7389fc81f260522a3150d7cc361b1efbc93e74d29bdcf8901f7b508"

  url "https://github.com/nouoxu/forge/releases/download/v#{version}/forge-#{version}-macos-#{arch}-app.tar.gz"
  name "Forge"
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"

  app "Forge.app"
  binary "#{appdir}/Forge.app/Contents/MacOS/forge"

  zap trash: [
    "~/Library/Application Support/Forge",
  ]
end
