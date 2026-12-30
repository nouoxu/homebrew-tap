# typed: false
# frozen_string_literal: true

class Nexus < Formula
  desc "Pure-Xu game and interactive graphics engine toolchain"
  homepage "https://nexus.xulang.org"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/nexus/releases/download/v0.3.0/nexus-v0.3.0-macos-arm64.tar.gz"
      sha256 "a71d3a62ea6e0ade93f6fc511f1ad0d2749d88753b0d0f33da7af5e163db5035"
    end

    on_intel do
      url "https://github.com/nouoxu/nexus/releases/download/v0.3.0/nexus-v0.3.0-macos-x64.tar.gz"
      sha256 "4716856af581356af3127a2840151377925ba8078feebe8e409a513c03e94ebc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/nexus/releases/download/v0.3.0/nexus-v0.3.0-linux-arm64.tar.gz"
      sha256 "b606b2e8eb626d5922bfd5946e6e46d79fd02dda5db3511aa2d23f692eceab10"
    end

    on_intel do
      url "https://github.com/nouoxu/nexus/releases/download/v0.3.0/nexus-v0.3.0-linux-x64.tar.gz"
      sha256 "14e3ced82a1b7c7f73e0aa9362d2d6fbdad5ed81ea6758701b1e91b1d33ae8e8"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"nexus" if (libexec/"nexus").exist?
    bin.write_exec_script libexec/"bin"/"nexus" if (libexec/"bin"/"nexus").exist?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nexus --version")
  end
end
