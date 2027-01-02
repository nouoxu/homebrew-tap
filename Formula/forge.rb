# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.19/forge-0.3.19-macos-arm64.tar.gz"
      sha256 "5363a2ac56f7d9289159d5848d88165a12797887cefeb2a84c63d830c9235802"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.19/forge-0.3.19-macos-x64.tar.gz"
      sha256 "5a415b41e34c0fcc63e5f4d1231c46f8bdc730ea539ca8c1f0e23f3d03ad2bd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.19/forge-0.3.19-linux-arm64.tar.gz"
      sha256 "eac7e706036dfd68a02e0045c10030c868d5b0f0eb36251cf3e54e6ad196a853"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.19/forge-0.3.19-linux-x64.tar.gz"
      sha256 "6914a619900c321f5853471763bf843b735849ac95c13f2683d15f09440af277"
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
