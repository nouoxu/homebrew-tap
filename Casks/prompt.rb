cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.11"
  sha256 arm:   "1f79ba5f134188eaff2625e71c25f7e4a4f2b4ba15ff8c432dc03633f90e3b68",
         intel: "f97c1765f0f7770ce6bca4f34317cbff432cc52727521ad326cc132a995ee1d8"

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
