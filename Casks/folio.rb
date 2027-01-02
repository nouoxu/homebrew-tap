cask "folio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "2ad41f4457799cf4df7af96b541080a56a7efdc5d5a763c7b02a7012d34e3ea9",
         intel: "a6c904b207b167b0b7f0da8095f88b70388ea5ecba3de654b6d23df04cebc4ed"

  url "https://github.com/nouoxu/folio/releases/download/v#{version}/folio-#{version}-macos-#{arch}-app.tar.gz"
  name "Folio"
  desc "Pure-Xu standalone file explorer with tags, structured search DSL, and FolioIdx v1 cache engine"
  homepage "https://folio.xulang.org"

  depends_on formula: "nouoxu/tap/assets"

  app "Folio.app"
  binary "#{appdir}/Folio.app/Contents/MacOS/folio"

  zap trash: [
    "~/Library/Application Support/Folio",
  ]
end
