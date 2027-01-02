# typed: false
# frozen_string_literal: true

class Horizon < Formula
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"
  version "0.26.2"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.2/horizon-0.26.2-macos-arm64.tar.gz"
      sha256 "65ad21658f78a4138efa11a5446fdeb171a1cefd9ee734acf83379c1073acdc9"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.2/horizon-0.26.2-macos-x64.tar.gz"
      sha256 "5cb64221476695c03979b26ad3e4867dc8c414017892e2ec970646e05a9fc2ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.2/horizon-0.26.2-linux-arm64.tar.gz"
      sha256 "e20d65949d4659ab1b3e8094a0abfda07b8c7d86a4d4689babc56c43b44f87bc"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.26.2/horizon-0.26.2-linux-x64.tar.gz"
      sha256 "bad55b12d179f5d72bdc31c78c6c457d4a8aca3070248c7371ddbb3e6cf02037"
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
