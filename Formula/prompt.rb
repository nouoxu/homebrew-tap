# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.9"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.9/prompt-0.3.9-macos-arm64.tar.gz"
      sha256 "c19bc861cb79394d89214c790a411c62b8bf6fb1c93aaa1e2f5058980c1d813e"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.9/prompt-0.3.9-macos-x64.tar.gz"
      sha256 "268b60f08f47db6fdcc9f00b78f2fa65fa5cf675b82d7fb15633d12e4c146e5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.9/prompt-0.3.9-linux-arm64.tar.gz"
      sha256 "cdaa9301c63a40db4c4e924d4c447adba149baba8bbcea478026fd887b0b5ecc"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.9/prompt-0.3.9-linux-x64.tar.gz"
      sha256 "955703c387c25a89f9a8700a36ed81d24b8146b0a05aa1d6d122a2f7a9a90f44"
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
