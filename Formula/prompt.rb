# typed: false
# frozen_string_literal: true

class Prompt < Formula
  desc "Pure-Xu GPU/framebuffer terminal emulator, DEC VT500 engine, and xush shell"
  homepage "https://prompt.xulang.org"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.4/prompt-0.3.4-macos-arm64.tar.gz"
      sha256 "883474cc23b477888dafe9fb70b2223053c9b3a7b37b253dcbcf3de81926e70e"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.4/prompt-0.3.4-macos-x64.tar.gz"
      sha256 "02769962c9272eeb1f58cce88e270857793894f092cf0389a216cc08fa16fc1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.4/prompt-0.3.4-linux-arm64.tar.gz"
      sha256 "9325eb361b57a162df647e246dc617d2ee79de257e394b70213612a7c36e7817"
    end

    on_intel do
      url "https://github.com/nouoxu/prompt/releases/download/v0.3.4/prompt-0.3.4-linux-x64.tar.gz"
      sha256 "f16356a32f8877fab7e136c2682ef4646f69643554bbae95e8f7255ca652bc83"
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
