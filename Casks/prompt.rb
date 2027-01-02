cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.22"
  sha256 arm:   "3664828fc27a97727411ed525b48949c121fd90b6ea224b6fc29ed7246409925",
         intel: "2181148ab07c851898257c6b62684c58cdfa454f4cea211c0e8d5143e8f3d083"

  url "https://github.com/nouoxu/prompt/releases/download/v#{version}/Prompt-#{version}-macos-#{arch}.dmg"
  name "Prompt"
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"

  app "Prompt.app"
  binary "#{appdir}/Prompt.app/Contents/MacOS/prompt"
  binary "#{appdir}/Prompt.app/Contents/MacOS/xush"

  zap trash: [
    "~/Library/Application Support/Prompt",
  ]
end
