# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.21"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.21/prompt-0.3.21-macos-arm64.tar.gz"
      sha256 "d5d7b58eced206738325aed3b9f74b6edaeb7bad578990398cacd3a514963469"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.21/prompt-0.3.21-macos-x64.tar.gz"
      sha256 "a2483e3b1171686317ee26867f45d266252be8006ecfc70c2b475b60a09e611c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.21/prompt-0.3.21-linux-arm64.tar.gz"
      sha256 "3fbd9c5e6da91042d303a5611f8db332fd4601b1e698992719dd30f5af929fd2"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.21/prompt-0.3.21-linux-x64.tar.gz"
      sha256 "858440b98e32546629d448c16ede6366817f8098e49c0d06bc9d7b834289db74"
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
