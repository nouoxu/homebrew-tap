# typed: false
# frozen_string_literal: true

class Horizon < Formula
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"
  version "0.21.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.2/horizon-0.21.2-macos-arm64.tar.gz"
      sha256 "ce1fd56209d471c71613fb16ba8eda8571e429ce75f618c965f3d3264067f28d"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.2/horizon-0.21.2-macos-x64.tar.gz"
      sha256 "69bb200dc5100b3d767a3150ad9fc25bce57467e666a89d059455145d69e49a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.2/horizon-0.21.2-linux-arm64.tar.gz"
      sha256 "dbd76cdd61d3dc4ccd9837d3a19df8168bd783d94092ac4a5044a5067a6b3747"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.2/horizon-0.21.2-linux-x64.tar.gz"
      sha256 "5786cfdca80005ce3726686a173ee4b257721a7466ed3ec1c68b96040c95c7f7"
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
