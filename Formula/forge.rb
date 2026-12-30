# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.0/forge-0.3.0-macos-arm64.tar.gz"
      sha256 "97a220a059e5a15b15cae226ee47505539516ee49569d1ae6800753ffba54c95"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.0/forge-0.3.0-macos-x64.tar.gz"
      sha256 "9ca6e4d16deda468cabcd4995f0e3ce4e152c7ed4e7eb12699cee15b6873e881"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.0/forge-0.3.0-linux-arm64.tar.gz"
      sha256 "029621f710eabe9a04580ae0971572253b7c930f3d3b1a2999a9e46bf16e9873"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.0/forge-0.3.0-linux-x64.tar.gz"
      sha256 "512805fda7b65edbf7a33b2136ee559e90a58c6c99ccebf3048edbe5eada2c42"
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
