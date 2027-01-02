cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.21"
  sha256 arm:   "fcf2e11e802cfb076e0bf3cb958a6b0f9cffc48f0bb476506fb03ca268b7bf1a",
         intel: "a2ed051d8864025ae200396772989b454cb33ef237d1f73b1fd9ed5b79bef66d"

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
