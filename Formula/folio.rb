# typed: false
# frozen_string_literal: true

class Folio < Formula
  desc "Pure-Xu standalone file explorer with tags, structured search DSL, and FolioIdx v1 cache engine"
  homepage "https://folio.xulang.org"
  version "0.1.4"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.4/folio-0.1.4-macos-arm64.tar.gz"
      sha256 "5ba3ef57ac736cdbac05730f24176aaac70490ae18d3a5c1fb445ea305487a56"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.4/folio-0.1.4-macos-x64.tar.gz"
      sha256 "ffa8a7e1b6c88f7662d1ceb2912a8546a42cda020680789d5dac9d4d5786eb7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.4/folio-0.1.4-linux-arm64.tar.gz"
      sha256 "37caef2192282b97a2a5e4f5a5fb97e897f31a04ca4386eb615399d2c9081a7e"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.4/folio-0.1.4-linux-x64.tar.gz"
      sha256 "c17ccc5ebb71cb6d82c82c0d2609df1f3f096a4fd455d25b38ca670c856d243a"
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
