cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "489a3f5fe03d6e470d8a9904f037830511b23ae734a39845778068fab9faf178",
         intel: "f80054bd46d36b2ef788d4c3bfc82c9dd246419ba042168511a1bfb23f765c45"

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
