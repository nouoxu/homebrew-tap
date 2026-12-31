cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.7"
  sha256 arm:   "9a7f2392d7a0c71a41e53d9396cb24ec808af7963377d03a8d638ab5c6373051",
         intel: "d6c3bccad0704ff83fcbad429097c483d952367bb6bbc3ea7f387cbdfa4cce6b"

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
