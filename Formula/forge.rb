# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.4/forge-0.3.4-macos-arm64.tar.gz"
      sha256 "acbb57e015a80f9a3974d65c27a9ae980d6ed6c6d59488f9aed5b1baaf237d69"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.4/forge-0.3.4-macos-x64.tar.gz"
      sha256 "0b3240bb66b06c1d3365877c4ee6df31eb526cb5ab349c78f6429ba585dfb943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.4/forge-0.3.4-linux-arm64.tar.gz"
      sha256 "aef3ff3e49dd53fdf6c98737fc026c9ab88a732b1775532b7a667dc26e486b52"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.4/forge-0.3.4-linux-x64.tar.gz"
      sha256 "bb2677c244086f06c5dd5e65afa1baa1625e33fca29258a1587519ea60f5638c"
    end
  end

  def install
    libexec.install "forge"
    libexec.install "assets" if File.exist?("assets")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    bin.write_exec_script libexec/"forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge --version")
  end
end
