cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "3ad5a465ee0876e858d0d460f5ff872e6a97cca7bf62ccb0171ed042cea5b1ad",
         intel: "d8a31e4cb907bf6ce514a078c1d262250b045eb084667626372007b3caef53df"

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
