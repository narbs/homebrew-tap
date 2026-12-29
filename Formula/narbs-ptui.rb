class NarbsPtui < Formula
  desc "Terminal image viewer with a file browser and live previews"
  homepage "https://github.com/narbs/ptui"
  license "MIT"

  # Run-time tools ptui shells out to (it checks for both at startup).
  depends_on "chafa"
  depends_on "imagemagick"

  on_macos do
    on_arm do
      url "https://github.com/narbs/ptui/releases/download/v2.9.1/ptui-2.9.1-mac-arm64.tar.gz"
      sha256 "60bd577e4558b971395f85727e7a4d359210a81b329277a78353bea90944398a"
    end
    on_intel do
      url "https://github.com/narbs/ptui/releases/download/v2.9.1/ptui-2.9.1-mac-x86_64.tar.gz"
      sha256 "823a377113826e2a701a6177256d012d25c8cfc1eb35ec33f47909d70b267c11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/narbs/ptui/releases/download/v2.9.1/ptui-2.9.1-aarch64.tar.gz"
      sha256 "e161f7c27a2ff59ca11f3875f59608c9909a64f6735f6520f2952ab6f6999744"
    end
    on_intel do
      url "https://github.com/narbs/ptui/releases/download/v2.9.1/ptui-2.9.1-x86_64.tar.gz"
      sha256 "ce26af18bb8a9ed86d0d3322f170cca4bc96b3b7500437a3cf31bfa8c10556d6"
    end
  end

  def install
    bin.install "ptui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ptui --version")
  end
end
