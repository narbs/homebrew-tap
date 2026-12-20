class NarbsPtui < Formula
  desc "PTUI"
  homepage "https://github.com/narbs/ptui"
  url "https://github.com/narbs/ptui/archive/refs/tags/v2.8.0.tar.gz"
  sha256 "1e7e26d44181e8b0700fce3c74095384f3790c22c4d6be050bc172c489bad314"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "nasm" => :build
  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "chafa"
  depends_on "glib"
  depends_on "imagemagick"

  on_macos do
    depends_on "gettext"
  end

  def install
    system "cargo", "install", "--features", "fast-jpeg", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ptui --version")
  end
end
