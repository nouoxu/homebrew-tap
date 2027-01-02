cask "horizon" do
  arch arm: "arm64", intel: "x64"

  version "0.26.3"
  sha256 arm:   "9c38ba01667e873e675b947e461e165f48e203a88e87edf09ecb02651e58d898",
         intel: "a2b7475c8629101a141f2623697ae3e2cb3137fb55af7db544a2af4a75a8a0db"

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
