cask "horizon" do
  arch arm: "arm64", intel: "x64"

  version "0.26.2"
  sha256 arm:   "0784f8ec3ac6e26be42c7414f73af143134096f49aa3c618bf24bfc6793711e3",
         intel: "91e73e9bd86236780742db92a3c7d447bfc1179d012fe5666ba9a75d244fd17f"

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
