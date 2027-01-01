# typed: false
# frozen_string_literal: true

class Forge < Formula
  desc "Pure-Xu cross-platform GPU/framebuffer code and text editor"
  homepage "https://forge.xulang.org"
  version "0.3.8"
  license "MIT"

  depends_on "nouoxu/tap/assets"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.8/forge-0.3.8-macos-arm64.tar.gz"
      sha256 "fb74990fba62a7fa635fb2c4fc137a19c5ea6b123c1e93b759c53a13ccf21012"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.8/forge-0.3.8-macos-x64.tar.gz"
      sha256 "bdf1a737d55f951580079355a2c1e9b9cf0e6739470291dfd658ca5d389f0682"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.8/forge-0.3.8-linux-arm64.tar.gz"
      sha256 "e41bf52d77f0274cbfaeba8f79e161ac1d17dc7e1c3651d237a532810c1c82e2"
    end

    on_intel do
      url "https://github.com/nouoxu/forge/releases/download/v0.3.8/forge-0.3.8-linux-x64.tar.gz"
      sha256 "d8a6f1f2c7cb740234497ba4636b905d49dfae81d6cbfe6f838aa1c4cab37f85"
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
