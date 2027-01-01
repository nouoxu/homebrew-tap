# typed: false
# frozen_string_literal: true

class Horizon < Formula
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"
  version "0.21.5"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.5/horizon-0.21.5-macos-arm64.tar.gz"
      sha256 "585eb36ab0a4b76a389ac728ffceb73ab6143060aef4d675fcb2cb8fc3f60d5b"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.5/horizon-0.21.5-macos-x64.tar.gz"
      sha256 "fa6400bec8864fd0c7e1679673ce6e4896ac55f72cfd8d523f5e7ea518f33535"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.5/horizon-0.21.5-linux-arm64.tar.gz"
      sha256 "23ce4a16863e098e85550ff450cb042489fdc488803fe112fc6673159b5a279f"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.5/horizon-0.21.5-linux-x64.tar.gz"
      sha256 "4601229afac97a15231f5af772e45a2e771d788c4dccf8a32c615f01c7ecd69b"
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
