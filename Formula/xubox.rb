# typed: false
# frozen_string_literal: true

class Xubox < Formula
  desc "Zero-GC, single-binary cross-platform container engine written in Xu"
  homepage "https://xubox.xulang.org"
  version "0.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.10/xubox-0.3.10-macos-arm64.tar.gz"
      sha256 "536520bbb8ef6c6dcd98e44352527cafb2b12c195f684ac2e2e8866ddf72cbfa"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.10/xubox-0.3.10-macos-x64.tar.gz"
      sha256 "20871fecb87180a29bc63e3309b10bfce31ba979dc8114c9c40777305e833a94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.10/xubox-0.3.10-linux-arm64.tar.gz"
      sha256 "bfdb940f057af60879a3a2c897b3ec7b33d4b81f8cd2aee1834c72659b6f2c14"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.10/xubox-0.3.10-linux-x64.tar.gz"
      sha256 "802eaa401d39f09e92d30c2209c9ad1e52c748298fc254ecf30bf7db6810966e"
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
