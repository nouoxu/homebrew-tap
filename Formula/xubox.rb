# typed: false
# frozen_string_literal: true

class Xubox < Formula
  desc "Zero-GC, single-binary cross-platform container engine written in Xu"
  homepage "https://xubox.xulang.org"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.7/xubox-0.3.7-macos-arm64.tar.gz"
      sha256 "efcf051bcb57efa6185db17f57ce8017015e92680e7aea0a40a610b182b1ffc0"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.7/xubox-0.3.7-macos-x64.tar.gz"
      sha256 "9bf0f8211ba2af95984dc1e5d4a54d7fa0a95e0a9c59d72c98a8bbec25c6e0b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.7/xubox-0.3.7-linux-arm64.tar.gz"
      sha256 "b8eed0717f274b25ecf22bef50e5fd5346c221f6ea6a1023a0a22559d6ef72dd"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.7/xubox-0.3.7-linux-x64.tar.gz"
      sha256 "55b0cd99f999df6ee01d38b9d2f1fbd0633ce6a1dee3457e4a3a828c6f73a369"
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
