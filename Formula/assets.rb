# typed: false
# frozen_string_literal: true

class Assets < Formula
  desc "Shared fonts, skins, lookup tables, unified system config, App Store & brand assets for Xu ecosystem apps"
  homepage "https://assets.xulang.org"
  url "https://github.com/nouoxu/assets/releases/download/v0.1.0/assets-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "64db6da7a008d14fecb2e593a2f959bf74c532034c322e180fb2a66b394a2f3a"
  license "MIT"

  def install
    %w[fonts skins tables defaults brand].each do |dir|
      pkgshare.install dir if File.directory?(dir)
    end
    pkgshare.install "manifest.xun" if File.exist?("manifest.xun")
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
  end

  def caveats
    <<~EOS
      Shared Xu ecosystem assets installed to:
        #{pkgshare}
      App Store catalog URL is configured via ~/.config/xu/store.xun
      (default: https://assets.xulang.org/catalog.xun).
    EOS
  end

  test do
    assert_predicate pkgshare/"fonts/font.ttf", :exist?
    assert_predicate pkgshare/"brand/logo.png", :exist?
    assert_predicate pkgshare/"brand/sponsor_qr.png", :exist?
    assert_predicate pkgshare/"defaults/store.xun", :exist?
  end
end
