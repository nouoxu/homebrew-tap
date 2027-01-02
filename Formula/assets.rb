# typed: false
# frozen_string_literal: true

class Assets < Formula
  desc "Shared fonts, skins, lookup tables, unified system config, App Store & brand assets for Xu ecosystem apps"
  homepage "https://assets.xulang.org"
  url "https://github.com/nouoxu/assets/releases/download/v0.1.4/assets-0.1.4.tar.gz"
  version "0.1.4"
  sha256 "94fbe5b566496ae2e9ed6838434dadcb0dd3a3cf2b079268cc3f8e73a36069d1"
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
