# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.10"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.10/forge-0.3.10-macos-arm64.tar.gz"
      sha256 "84f6489741393580fa977483479863e1379626e6c3dd0cc40489c99829f6bc6e"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.10/forge-0.3.10-macos-x64.tar.gz"
      sha256 "63fddbbd3b51915f7c33f18c62dc536310562ed7ff1b5883679cf535ea8a7f20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.10/forge-0.3.10-linux-arm64.tar.gz"
      sha256 "3986a74b9eadfd38d185ff261d8438117814cba7056f30494a695e48c4fd0ae5"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.10/forge-0.3.10-linux-x64.tar.gz"
      sha256 "85c99c5eb359654aa94f42c1168706dcc214e82ed0efda3c1dd942fbb0d5d815"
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
