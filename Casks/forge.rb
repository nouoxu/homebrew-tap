cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.7"
  sha256 arm:   "9a98691ba76b3a2ed1eea154c9bf5ce7cddfca68266ca2dde3dd95fc950d55e1",
         intel: "7a3c1bf7f2638704cbc3526608cc366cb1c0c75b27201e9b2c0c44d56698e711"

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
