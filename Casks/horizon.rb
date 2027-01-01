cask "horizon" do
  arch arm: "arm64", intel: "x64"

  version "0.21.5"
  sha256 arm:   "d782b385fd108c301f5f4e020b11bd880ddd0faa62117b2e40718d71b836e116",
         intel: "af4fdc8a49290d9ceed630f02dedea2cfd03462ce05c8d7fa905264eab6e8d83"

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
