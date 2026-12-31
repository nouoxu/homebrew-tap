# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.7/forge-0.3.7-macos-arm64.tar.gz"
      sha256 "6a00a2e0979b13e363a3b4c9c02660613aba9ce9d74779288f4f0004265ad3ac"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.7/forge-0.3.7-macos-x64.tar.gz"
      sha256 "d95eb45ef7c6b2d4fc070e6c7665f844aa8136460faa5f2c10fba96e8cc5cb2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.7/forge-0.3.7-linux-arm64.tar.gz"
      sha256 "7866b92454560e4f520ac28e8e8a841eead53eb000cd061a4885e9e640ac869a"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.7/forge-0.3.7-linux-x64.tar.gz"
      sha256 "a6bdc90347c5795a1bda67970702968950cdf2430fb31f1b47904396b048f62f"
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
