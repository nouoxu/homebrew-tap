cask "xubox" do
  arch arm: "arm64", intel: "x64"

  version "0.3.9"
  sha256 arm:   "f14a34cfd1644e7985bffe889cb1c9d1cb614b6e8b3acf10d739e4e1d0ae42ed",
         intel: "1e1427a2253c0bcb733c73b65bdc31fefcb89559e3930268aeed32cf95f1457d"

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
