# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.7/prompt-0.3.7-macos-arm64.tar.gz"
      sha256 "14ec84df316081ade32d8ce0a0cdfdfe7504914eea3675c0588981cbe2f75fd0"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.7/prompt-0.3.7-macos-x64.tar.gz"
      sha256 "8a3157ecfb035cec3a6724c7fa3860ea05eab8670950ef2cb1257779209cb3ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.7/prompt-0.3.7-linux-arm64.tar.gz"
      sha256 "7c3394637e15f4c3c923beee39263005c971eeac0e59922145e069b1bf1849c1"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.7/prompt-0.3.7-linux-x64.tar.gz"
      sha256 "63684905ddd9b8c1242b3c6ff993569f9c58c9b1b0ba44d18ab52efb2be74663"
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
