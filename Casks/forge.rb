cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.10"
  sha256 arm:   "c819ba882ed97c642d832663db7ad4dc8b265690ffd4b823e29b334dbb4e213e",
         intel: "aacd34ee83d11ad59bbc941e43ea08fd7ffc7d71d510f1b9b1672939ed6a34dd"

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
