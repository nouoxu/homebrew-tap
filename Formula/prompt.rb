# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.6/prompt-0.3.6-macos-arm64.tar.gz"
      sha256 "6bf61d8952d66174a02608af60f2ff897ea56d9b53076592ffa5f9029a007c95"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.6/prompt-0.3.6-macos-x64.tar.gz"
      sha256 "1e2b5bf864ff38de2c91d4a5dbd0452cbd3ba7b40c53aa3a3e85e6293c0f6cea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.6/prompt-0.3.6-linux-arm64.tar.gz"
      sha256 "a2b313ae8d7416a3155c7674aab1ba7830b6403ba4db779ab148c2898e60428d"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.6/prompt-0.3.6-linux-x64.tar.gz"
      sha256 "adce0f010ff7657bc6fdb9777fd8796ddfadef34646eb54a070734980e9e12bf"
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
