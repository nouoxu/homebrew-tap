# typed: false
# frozen_string_literal: true

class Horizon < Formula
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"
  version "0.26.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.3/horizon-0.26.3-macos-arm64.tar.gz"
      sha256 "7fdf7847c303f6be49e76dae30ba5a48992d09f957f0c60ef08d9b209a87f262"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.3/horizon-0.26.3-macos-x64.tar.gz"
      sha256 "aee6d64576e1a930e2ff31cd8da413d1ae5baeef09331d702154691f59cdf09b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.3/horizon-0.26.3-linux-arm64.tar.gz"
      sha256 "f05925ef7b1fd264a87b35e9c00d99ced390f5fc8498f30fcf33aab6b0e83743"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.3/horizon-0.26.3-linux-x64.tar.gz"
      sha256 "7fb035a9bda56ec41a793e38333f437bb42edf9f18d401fe98f7ae7b99d5c7e4"
    end
  end

  def install
    libexec.install "horizon"
    libexec.install "assets" if File.exist?("assets")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    bin.write_exec_script libexec/"horizon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/horizon --version")
  end
end
