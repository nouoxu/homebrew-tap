# typed: false
# frozen_string_literal: true

class Horizon < Formula
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"
  version "0.21.4"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.4/horizon-0.21.4-macos-arm64.tar.gz"
      sha256 "59f242b6044d2f7ba25af4dbbd9f6b02e812995bcea8782f64db6d9b8a538983"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.4/horizon-0.21.4-macos-x64.tar.gz"
      sha256 "a28604af26035d6d515d673ab73603532bd6a5b87257bb289d7b929a89213ad0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.4/horizon-0.21.4-linux-arm64.tar.gz"
      sha256 "88ba885add945e9b68ef4f771a9c6540b5a52464df0bf0771e98b74d56c6d4e5"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.4/horizon-0.21.4-linux-x64.tar.gz"
      sha256 "59630cf570bbc97701ac89c7cf300bb3b6c1427ffbb11215fee620528a4d41e5"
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
