cask "horizon" do
  arch arm: "arm64", intel: "x64"

  version "0.21.4"
  sha256 arm:   "c1ad55f0acd03f674c8b5b25e7e750116534107964ceef7c69ae7ab68f74ca5d",
         intel: "149b888ffbe35f81577b7f5df211f4b345f316beca0f7949cbbf2e92924362f7"

  url "https://github.com/nouoxu/horizon/releases/download/v#{version}/horizon-#{version}-macos-#{arch}-app.tar.gz"
  name "Horizon"
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"

  depends_on formula: "nouoxu/tap/assets"

  app "Horizon.app"
  binary "#{appdir}/Horizon.app/Contents/MacOS/horizon"

  zap trash: [
    "~/Library/Application Support/Horizon",
  ]
end
