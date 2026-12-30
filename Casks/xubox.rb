cask "xubox" do
  arch arm: "arm64", intel: "x64"

  version "0.3.5"
  sha256 arm:   "70e40896ec0a171149d97c4d85072a2b96313a2c651f883896729f32d8a0e480",
         intel: "300c983e88acb3f3ce375dc19dd111c2d8ad255af0c7e7f77c39a8e8ac529598"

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
