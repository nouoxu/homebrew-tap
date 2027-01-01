# typed: false
# frozen_string_literal: true

class Folio < Formula
  desc "Pure-Xu standalone file explorer with tags, structured search DSL, and FolioIdx v1 cache engine"
  homepage "https://folio.xulang.org"
  version "0.1.1"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.1/folio-0.1.1-macos-arm64.tar.gz"
      sha256 "e04146bb71091612c9705c8c1e56a8eb1fe005d93318711d6a43863084ceae0c"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.1/folio-0.1.1-macos-x64.tar.gz"
      sha256 "1e37d907ac7f2e9ab6589972fc98bdbd4f9caff32aaccea1bc35bb81b6daa4b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.1/folio-0.1.1-linux-arm64.tar.gz"
      sha256 "b73981a5d8e2a69589ab175607670ca428aab40c92c2520932405279d308b861"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.1/folio-0.1.1-linux-x64.tar.gz"
      sha256 "557b66543c9f184fe3792d22d24a614b8774c4cb815f1a747171bf45ffbd7bb7"
    end
  end

  def install
    libexec.install "folio"
    libexec.install "assets" if File.exist?("assets")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    bin.write_exec_script libexec/"folio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/folio --version")
  end
end
