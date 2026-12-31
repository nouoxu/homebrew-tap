cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.5"
  sha256 arm:   "b87ab32384c891eff6c202050b4398432791bac306bdf246d620582f01353b22",
         intel: "ffd1aa038ab2f61fcf65868b3c734b04d905db65d899f9431a9f0c4f8c74e5bb"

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
