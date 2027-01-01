cask "folio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "ed4974263dc77e5ffb6b20a09e7794407cd71c0354ffee20a286b85bbf47cf66",
         intel: "bec5112f11be5488e601df2c1a60fcd29855fac38a9d58075d48420e5c940782"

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
