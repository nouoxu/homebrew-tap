# typed: false
# frozen_string_literal: true

class Xum < Formula
  desc "GPU-first multi-core media & AI engine written in Xu"
  homepage "https://github.com/nouoxu/xum"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouoxu/xum/releases/download/v0.4.0/xum-v0.4.0-macos-arm64.tar.gz"
      sha256 "19bd1ff32dc82bffe830488f71edc75acae47c7b4118e67be32b93a342869512"
    end

    on_intel do
      url "https://github.com/nouoxu/xum/releases/download/v0.4.0/xum-v0.4.0-macos-x64.tar.gz"
      sha256 "d9ba2b2bc472b6fefdfcbe35aa7ed760e0f7ffc9cd6e02001e5d08d21a71fe4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouoxu/xum/releases/download/v0.4.0/xum-v0.4.0-linux-arm64.tar.gz"
      sha256 "79052121bc44fd6abfa390da9ab4ba46f29a95dd07e57023e35df034c9c95f8f"
    end

    on_intel do
      url "https://github.com/nouoxu/xum/releases/download/v0.4.0/xum-v0.4.0-linux-x64.tar.gz"
      sha256 "df96126de6ba9a48061675ce667b6dd6b3ec04a095487ef1eccef8cc6933e67e"
    end
  end

  def install
    libexec.install "xum", "native"
    bin.write_exec_script libexec/"xum"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
  end

  test do
    assert_match "xum #{version}", shell_output("#{bin}/xum --version")
  end
end
