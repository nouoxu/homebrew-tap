cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.6"
  sha256 arm:   "42603064cabb9881aa24f79d89cea70e8c63d44985bc2981c85dac30736ed75d",
         intel: "7f8204e9311899c5576421ced34c05e1368d298cd076fa026f1d141668f81b68"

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
