# typed: false
# frozen_string_literal: true

class Xubox < Formula
  desc "Zero-GC, single-binary cross-platform container engine written in Xu"
  homepage "https://xubox.xulang.org"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.5/xubox-0.3.5-macos-arm64.tar.gz"
      sha256 "077281f0b09e68bcbba6c6c583ede18f5608467d85cea7ee369f67ac31a4fd22"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.5/xubox-0.3.5-macos-x64.tar.gz"
      sha256 "df5398e72d4679f2712789e2be6d6242501c33adbeb770cd1d75772fa327a90b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.5/xubox-0.3.5-linux-arm64.tar.gz"
      sha256 "0260dfbb2e5ead35cb4d31c7ff68517a0805989ba70ae44b792297600650ccd8"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.5/xubox-0.3.5-linux-x64.tar.gz"
      sha256 "c92550cddc3bd8006877287768e3755a8469b928010bb92547cd4f4ef69cfcbd"
    end
  end

  def install
    bin.install "xubox"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xubox --version")
  end
end
