# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.6/forge-0.3.6-macos-arm64.tar.gz"
      sha256 "ba121aa8a043603c06b2ab3a169afb07e46da65edc7ebecd0b79cfdb1265cba1"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.6/forge-0.3.6-macos-x64.tar.gz"
      sha256 "a4c0ed6cd9da30ae4dbcc72542c8edf50b44e6886b237318e4255a9c3fa9935d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.6/forge-0.3.6-linux-arm64.tar.gz"
      sha256 "7aa6990747d630bac63e8f12dde74480fa091554cee6e4e4ccfab25f86f0a70d"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.6/forge-0.3.6-linux-x64.tar.gz"
      sha256 "290c0e48a83d6eb0d0516c56140d0452832b0da4937d7c0d17135619a53e7a05"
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
