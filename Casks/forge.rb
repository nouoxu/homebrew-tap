cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "13a46c79ce4099dd155237d957825ae9477087ded951875aecd126a64e7c5868",
         intel: "bbada1124d9d341a8545d24c7f040f9c70d5791f13010122ce108fe9c2f3cc64"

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
