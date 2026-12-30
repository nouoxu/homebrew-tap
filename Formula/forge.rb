# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.3/forge-0.3.3-macos-arm64.tar.gz"
      sha256 "658af469a22267297dbf07000412be26b93713315e7d228782d14b5da683f019"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.3/forge-0.3.3-macos-x64.tar.gz"
      sha256 "b7e9341d971d39a26add9da553dcbe4a9a22c576ac2c2c9863930f10126f32b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.3/forge-0.3.3-linux-arm64.tar.gz"
      sha256 "e7a2fa2af071bec6f548bfdf3e00c72117ede347e79adf87ac85b786340a57a8"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.3/forge-0.3.3-linux-x64.tar.gz"
      sha256 "ba72006af9afa3f48a61b49db6eba61ff2d1f6c0d151630bc949981d43762df9"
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
