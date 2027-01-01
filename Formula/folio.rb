# typed: false
# frozen_string_literal: true

class Folio < Formula
  desc "Pure-Xu standalone file explorer with tags, structured search DSL, and FolioIdx v1 cache engine"
  homepage "https://folio.xulang.org"
  version "0.1.0"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.0/folio-0.1.0-macos-arm64.tar.gz"
      sha256 "383508bfb8d588084813fe5c8ae5dd5617540f95069584cc71c9e38926af5ba8"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.0/folio-0.1.0-macos-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.0/folio-0.1.0-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.0/folio-0.1.0-linux-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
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
