cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.18"
  sha256 arm:   "fb6363211d606ae2876d077a16d91d4f4acceef44cf8d86cdaaee7b0ecce39ed",
         intel: "9215cc78f08eece4b96811a2751cbc996cd0b47e57581d304fb1c4437f74f73a"

  url "https://github.com/nouoxu/forge/releases/download/v#{version}/forge-#{version}-macos-#{arch}-app.tar.gz"
  name "Forge"
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"

  depends_on formula: "nouoxu/tap/assets"

  app "Forge.app"
  binary "#{appdir}/Forge.app/Contents/MacOS/forge"

  zap trash: [
    "~/Library/Application Support/Forge",
  ]
end
