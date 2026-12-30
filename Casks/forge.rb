cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "aa2d7bd01649890c9ca85d49e1b1e4d0d3fff3d78f36c5711c2cb6fd7c2b79ce",
         intel: "049d1d5d4a684a9040ff8c5b7c606f93cc0a1b080e3b9c722f388f340500f17e"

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
