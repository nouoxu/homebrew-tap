cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "c6ae3f7c5ccfd6d8ca49cd87c03961abf4e4ccc60023c9f61d4629a81b838c42",
         intel: "0a7d336d76a3a0e846ef2242ed32013a07ebb70c275fbd414e9d6bdef2d6857d"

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
