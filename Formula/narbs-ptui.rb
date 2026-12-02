class NarbsPtui < Formula
  desc "PTUI"
  homepage "https://github.com/narbs/ptui"
  url "https://github.com/narbs/ptui/archive/refs/tags/v2.7.9.tar.gz"
  sha256 "4888dbe4b7065b8b563fefe44b0b6842d68639455d7d65af644c453f7d1db409"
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
