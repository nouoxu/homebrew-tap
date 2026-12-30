# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.3/prompt-0.3.3-macos-arm64.tar.gz"
      sha256 "c9d24009adb67a17e6f65cd3eb9c5d3485ee9e9baaeef88482f01940537513b8"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.3/prompt-0.3.3-macos-x64.tar.gz"
      sha256 "0f77cd77bb7401db0456c511f1e92e17456d7eb61769427bded16ef1d7436446"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.3/prompt-0.3.3-linux-arm64.tar.gz"
      sha256 "2536f4319beb9897e29869bace1c9e92fbd16150ca8b83eaa1d4240974d383e0"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.3/prompt-0.3.3-linux-x64.tar.gz"
      sha256 "1f10613905120427cdbed1403cb15afad94defc318c199cc0c888b6bb4e569a9"
    end
  end

  def install
    libexec.install "prompt", "xush", "assets", "config.xun"
    doc.install "README.md", "README.zh-CN.md", "REFERENCES.md", "LICENSE"
    bin.write_exec_script libexec/"prompt"
    bin.write_exec_script libexec/"xush"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prompt --version")
    assert_match version.to_s, shell_output("#{bin}/xush --version")
  end
end
