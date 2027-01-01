cask "folio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "50f2e52a35947225ee503ebaf3b843a60b290ede878b00104193b1c180bedc02",
         intel: "e1c43561365c0ba664992df6ead686bf00f3bc0d689b37749284470c93fff316"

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
