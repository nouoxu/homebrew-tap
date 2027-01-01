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
      sha256 "2888533e705b95bd3bbb44843224947f91080101f960e75614de6ce30d6fa6c8"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.0/folio-0.1.0-macos-x64.tar.gz"
      sha256 "9b71468c9c66d8b01e042bc85f7c91117a160273f7d42066cb28fe977a9e448d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.0/folio-0.1.0-linux-arm64.tar.gz"
      sha256 "31bec897ed9bb4a865ec15b867f4478e5a6685dd274fabcfd035026bbb268771"
    end

    on_intel do
      url "https://github.com/nouoxu/folio/releases/download/v0.1.0/folio-0.1.0-linux-x64.tar.gz"
      sha256 "0b84a54a68d0b052772129dfc19bfff493ce7bf32727b893a4726601dd5eef16"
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
