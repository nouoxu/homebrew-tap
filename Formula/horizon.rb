# typed: false
# frozen_string_literal: true

class Horizon < Formula
  desc "Pure-Xu cross-platform web browser engine and desktop app"
  homepage "https://horizon.xulang.org"
  version "0.21.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.1/horizon-0.21.1-macos-arm64.tar.gz"
      sha256 "19d6a6c2c370ff449dd29cc638b1ea0f899731742a67f656313fe2b553f701d7"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.1/horizon-0.21.1-macos-x64.tar.gz"
      sha256 "3eae6be3bba6d2bb93d68e61555f4a3e54a32d822372a03cb3e84f7b696bb204"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.1/horizon-0.21.1-linux-arm64.tar.gz"
      sha256 "4346e026d5af7ddd9ec08abc556b97469d6c8b85ca287cc28319d16d699a9d19"
    end

    on_intel do
      url "https://github.com/nouoxu/horizon/releases/download/v0.21.1/horizon-0.21.1-linux-x64.tar.gz"
      sha256 "636d48a7c068f9f882f8dfaa2e32fefe6a53bd69ec0277bce2316909add3bea3"
    end
  end

  def install
    libexec.install "horizon"
    libexec.install "assets" if File.exist?("assets")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    bin.write_exec_script libexec/"horizon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/horizon --version")
  end
end
