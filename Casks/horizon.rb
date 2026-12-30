cask "horizon" do
  arch arm: "arm64", intel: "x64"

  version "0.21.3"
  sha256 arm:   "0733dc025f30f792c73f7c0b0f118a3e1d86ae2a516c407a73c56ce97c37ceed",
         intel: "cf79c4860c65235f0729ab350e24172b2f190549951eb4c8fb1f213c06cb8cba"

  url "https://github.com/nouoxu/horizon/releases/download/v#{version}/horizon-#{version}-macos-#{arch}-app.tar.gz"
  name "Horizon"
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"

  app "Horizon.app"
  binary "#{appdir}/Horizon.app/Contents/MacOS/horizon"

  zap trash: [
    "~/Library/Application Support/Horizon",
  ]
end
