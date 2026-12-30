cask "horizon" do
  arch arm: "arm64", intel: "x64"

  version "0.21.2"
  sha256 arm:   "dc1376077d70cd91c0cc4c527712e3d9f2a4c9f4b49171f2e9447db049b5dffc",
         intel: "6577239ebb8329d12a57a68df21b68142b2c80dba68f18583e9aabf597f562f8"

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
