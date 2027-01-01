cask "folio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "3d6b33ad15c5a0fab3478263511a45f38c23346f65f80968aa7b4e1b3b0053a0",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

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
