# typed: false
# frozen_string_literal: true

class Xubox < Formula
  desc "Zero-GC, single-binary cross-platform container engine written in Xu"
  homepage "https://xubox.xulang.org"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.9/xubox-0.3.9-macos-arm64.tar.gz"
      sha256 "406bb6611dfde1760e9a74b0e21b5f44f71b3f714ec4f980367fdd940d2a42dc"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.9/xubox-0.3.9-macos-x64.tar.gz"
      sha256 "b121d8d0281a0efe738f2bf0f32e47698a380f4e42a89b0092da9497b87675ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.9/xubox-0.3.9-linux-arm64.tar.gz"
      sha256 "5e6cb74cc6fb7e7b1a3a5e956c3c676b3b0f172a810a87e60a58bcc9b6063a73"
    end

    on_intel do
      url "https://github.com/nouoxu/xubox/releases/download/v0.3.9/xubox-0.3.9-linux-x64.tar.gz"
      sha256 "c048b9fe6d1c8024df0f100333a9fb6e97e0e2c1ad39980a1ad022670879ba15"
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
