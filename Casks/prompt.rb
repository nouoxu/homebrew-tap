cask "prompt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "8c5de2617ffb31e86ec9345e6e22e8c45f73415686bede9267ee136bf3eee93d",
         intel: "21da29d3e930bb13e1d12899d289ade0a0bd734e818603f28cccb14eed420a60"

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
