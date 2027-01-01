cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.9"
  sha256 arm:   "a7389189e0f10e8945eb7e1310511598a85ca6cb80e2a80751312930a99f6ea3",
         intel: "0f3e057496683979116ca3e5b2e35bf0136cecce935edf6c8f8deb8276752539"

  url "https://github.com/nouoxu/prompt/releases/download/v#{version}/Prompt-#{version}-macos-#{arch}.dmg"
  name "Prompt"
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"

  depends_on formula: "nouoxu/tap/assets"

  app "Prompt.app"
  binary "#{appdir}/Prompt.app/Contents/MacOS/prompt"
  binary "#{appdir}/Prompt.app/Contents/MacOS/xush"

  zap trash: [
    "~/Library/Application Support/Prompt",
  ]
end
