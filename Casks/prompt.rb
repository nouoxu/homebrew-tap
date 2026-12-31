cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.6"
  sha256 arm:   "71933b492ee15579250e3ec9e2f4fc8014a6a62a6cde2f7e388317a7ba8ed8f1",
         intel: "0a6ed531174b957a5e0a84f06b932aef657feef9ff5bf6cac9138ef8ef037109"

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
