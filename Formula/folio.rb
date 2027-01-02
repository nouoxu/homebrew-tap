# typed: false
# frozen_string_literal: true

class Folio < Formula
  desc "Pure-Xu standalone file explorer with tags, structured search DSL, and FolioIdx v1 cache engine"
  homepage "https://folio.xulang.org"
  version "0.1.5"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.5/folio-0.1.5-macos-arm64.tar.gz"
      sha256 "2504b5640cd8a3976f081c35a88ad4fa4aea343a96a276bf5bee45716c79fffa"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.5/folio-0.1.5-macos-x64.tar.gz"
      sha256 "24bb72fab16e3ad52c1b831e9831cb4da2c4b3ef01bad595a81fa0f135522801"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.5/folio-0.1.5-linux-arm64.tar.gz"
      sha256 "cfefe8d21674c88d6ab86ced01b643a282862c3ec3f57e2ec689f64b088c6a55"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.5/folio-0.1.5-linux-x64.tar.gz"
      sha256 "bc4187d60797f4ddeae669f71bd1fcf1624e4d3cd188f420b08f2ec2526b229d"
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
