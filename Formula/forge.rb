# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.5/forge-0.3.5-macos-arm64.tar.gz"
      sha256 "c39207f686b78059d881515437c0f38b10bbc8c2e5e5828085859e936179009f"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.5/forge-0.3.5-macos-x64.tar.gz"
      sha256 "2df0dafe464787369bb668e44201297fa3938af08b8ed73e744f561bdd7df62f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.5/forge-0.3.5-linux-arm64.tar.gz"
      sha256 "b59d757a66d3fbe292db658eedf5aad0834ef2f646fe2b69751d98dc84db82a3"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.5/forge-0.3.5-linux-x64.tar.gz"
      sha256 "c10bf599df5ff0d244754988e8a479f266d1f32b2daf8811e4501f0038656ab7"
    end
  end

  def install
    libexec.install "forge"
    libexec.install "assets" if File.exist?("assets")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    bin.write_exec_script libexec/"forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge --version")
  end
end
