# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.22/prompt-0.3.22-macos-arm64.tar.gz"
      sha256 "801b3c09671f516a7efc70eddbfbdbb7d19560a0160fa0d979d1a73c13e33fc6"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.22/prompt-0.3.22-macos-x64.tar.gz"
      sha256 "858fa5d1551b87ce8da6f924ef55f3d36baf22cd819ca205f8af921b1c018e0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.22/prompt-0.3.22-linux-arm64.tar.gz"
      sha256 "32731d36d1459ea64c7a66ef510ef7ff0579b95e9f7e4d34fd84ec53de38be53"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.22/prompt-0.3.22-linux-x64.tar.gz"
      sha256 "cf016eb21238cf8312981ab4b3e8c41be4589ec79495e23407f76eb54a502635"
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
