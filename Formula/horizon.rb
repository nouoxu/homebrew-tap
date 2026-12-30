# typed: false
# frozen_string_literal: true

class Horizon < Formula
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"
  version "0.21.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.3/horizon-0.21.3-macos-arm64.tar.gz"
      sha256 "bde61c6e64dd11b07ee8acc68bbfc127a162d686d640a4f64134193fbaa75a01"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.3/horizon-0.21.3-macos-x64.tar.gz"
      sha256 "c52eb794caf73cfead61d36e7941327e66c82177aeaedce2acac5485e5203e4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.3/horizon-0.21.3-linux-arm64.tar.gz"
      sha256 "ebda0cbc301c80cbc5e5aa213dff3d0309fd060637a4e538bc650a998714dfc4"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.3/horizon-0.21.3-linux-x64.tar.gz"
      sha256 "d0e1ea853dd03e031f544019f8bbe79e0787600f6cf74ccddbb941dae4e90aa9"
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
