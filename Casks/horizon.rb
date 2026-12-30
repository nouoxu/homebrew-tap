cask "horizon" do
  arch arm: "arm64", intel: "x64"

  version "0.21.1"
  sha256 arm:   "fe9c694c654102cd79ea2c2e67326a951061468b43a9abfee5fd6f4e35450699",
         intel: "7523dab901ebcbbad1a496006f713432e88dbfaf59fea76c9865b76553f28bd2"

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
