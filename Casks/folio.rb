cask "folio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "87e959015a747c51ac86279148052fbc5e0873722e9e379bcb117d7fe794b9dd",
         intel: "117584a893b13c84dca3fb5596056afb42c5ff98baf43aa89ac574429c14677c"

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
