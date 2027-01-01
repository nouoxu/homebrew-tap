cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.8"
  sha256 arm:   "7aa29cfc263e6e6aed9dc8c4ffc6e1c178a30deaf4a970ac94c5cf12af791ac5",
         intel: "9190ec83dadc8fb580bc17c9ced0e27f15e8a41926aac2712057d0df100c8b11"

  url "https://github.com/nouoxu/forge/releases/download/v#{version}/forge-#{version}-macos-#{arch}-app.tar.gz"
  name "Forge"
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"

  depends_on formula: "nouoxu/tap/assets"

  app "Forge.app"
  binary "#{appdir}/Forge.app/Contents/MacOS/forge"

  zap trash: [
    "~/Library/Application Support/Forge",
  ]
end
