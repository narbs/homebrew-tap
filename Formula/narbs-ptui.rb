class NarbsPtui < Formula
  desc "PTUI"
  homepage "https://github.com/narbs/ptui"
  url "https://github.com/narbs/ptui/archive/refs/tags/v2.7.11.tar.gz"
  sha256 "583c87173d0ecf1ae32bd732f2d791f63f5dc94e28d0b20c6fc011a5a4df179a"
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
