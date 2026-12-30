# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.0/prompt-0.3.0-macos-arm64.tar.gz"
      sha256 "4913679d0ae35ab6396f728733e162999e3172a1adaf67f7931d23bec05985fb"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.0/prompt-0.3.0-macos-x64.tar.gz"
      sha256 "da627342cbc463c3f7149c96658c9d3f6115902cb738103186a3e81f018a6ae7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.0/prompt-0.3.0-linux-arm64.tar.gz"
      sha256 "3bce6c3fb48b270219ea26f831f3c97a56d858b96b1619ba7941936fd4b028c6"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.0/prompt-0.3.0-linux-x64.tar.gz"
      sha256 "8926226a4b79a18b9a8e079dcd7d3e22c8a58165f5eda68e6583fffde46bf07b"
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
