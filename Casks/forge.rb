cask "forge" do
  arch arm: "arm64", intel: "x64"

  version "0.3.19"
  sha256 arm:   "8aed20493067b1d4441d39b994c60c4f610af43ed1fcf5a6cccc4fff3806fd6b",
         intel: "ec40f35b66311e9335e17eb356a4790c5f71a89544f25efa644c744f6a0662d4"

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
