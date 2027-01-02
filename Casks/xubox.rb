cask "xubox" do
  arch arm: "arm64", intel: "x64"

  version "0.3.10"
  sha256 arm:   "ccd5c6c744761e8f1ddb6c1f5725b17384e822a00d7f73db135be3eb5adc1db6",
         intel: "a938ec632f36c1b13f7908b115963e9d1b03135a87a12ef2c04e18645b1ce1bf"

  url "https://github.com/nouoxu/xubox/releases/download/v#{version}/XuBox-#{version}-macos-#{arch}-app.tar.gz"
  name "XuBox"
  desc "Zero-GC, single-binary cross-platform container engine and desktop app"
  homepage "https://xubox.xulang.org"

  app "XuBox.app"
  binary "#{appdir}/XuBox.app/Contents/MacOS/XuBox"

  zap trash: [
    "~/Library/Application Support/XuBox",
  ]
end
