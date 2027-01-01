# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.11"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.11/prompt-0.3.11-macos-arm64.tar.gz"
      sha256 "e47d8014f77be4f793e1b9cea2805546e678874a9c68ffb5d03db41e48757a4e"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.11/prompt-0.3.11-macos-x64.tar.gz"
      sha256 "c67b69bb246420a2f5c2afabc9d4cffb73531d8fa660aa1a77c0782dad2762f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.11/prompt-0.3.11-linux-arm64.tar.gz"
      sha256 "ddb7d59b3f9b2ae613f6043bacc393f04f293cb5c2985d2fdb1cff66f2e3b3f0"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.11/prompt-0.3.11-linux-x64.tar.gz"
      sha256 "7e78f360ae4d5cb0e047845b71cad21633dfab5dcf8148956154c0e00bf4a0e1"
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
