# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.5/prompt-0.3.5-macos-arm64.tar.gz"
      sha256 "8bb0918478272059674c48f512266a6afa745a2655c522259b57ded5abf60d41"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.5/prompt-0.3.5-macos-x64.tar.gz"
      sha256 "e74b67d7d540abace9462b510c6fafb321bb410d19a9f2ec1e53dd863b5c335f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.5/prompt-0.3.5-linux-arm64.tar.gz"
      sha256 "df0e023621fde4a2b555416cbd8e54089adafa976f419ac998764d842fd69ce6"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.5/prompt-0.3.5-linux-x64.tar.gz"
      sha256 "ead77bcb43e340cde44bd1a50fdc49d6b11be9da29a0988f8aaa6cfb72d1f3c2"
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
