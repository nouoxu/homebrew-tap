cask "xubox" do
  arch arm: "arm64", intel: "x64"

  version "0.3.7"
  sha256 arm:   "3a6a9551215c4ac2aa10c18a9aa4c0c40fb6dbca0e75703dfdc9c39bfd3ba446",
         intel: "4a59dd64f382abb19c7f40c81a8e1d3a0927ea067266c226077474faf3e65289"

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
