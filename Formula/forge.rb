# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.18"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.18/forge-0.3.18-macos-arm64.tar.gz"
      sha256 "2d2caa94859d8ad121f3eb56e9bde785844d3a35fb18be6dbdc4280884610912"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.18/forge-0.3.18-macos-x64.tar.gz"
      sha256 "35de24a3d566806141783b4dfa080f3c98f58fb6bf73d8b772a73c23b4078617"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.18/forge-0.3.18-linux-arm64.tar.gz"
      sha256 "b82a96cc5afc5c5e4bcb62ea284f3f2b036754de38342e61cea004e7d3622f68"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.18/forge-0.3.18-linux-x64.tar.gz"
      sha256 "6fe996e0715b5e5a0355c255956d49ab5ac8f68472a0889882dec6a9ad23456b"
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
