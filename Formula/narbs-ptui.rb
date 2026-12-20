class NarbsPtui < Formula
  desc "Terminal image viewer with a file browser and live previews"
  homepage "https://github.com/narbs/ptui"
  license "MIT"

  # Run-time tools ptui shells out to (it checks for both at startup).
  depends_on "chafa"
  depends_on "imagemagick"

  on_macos do
    on_arm do
      url "https://github.com/narbs/ptui/releases/download/v2.9.0/ptui-2.9.0-mac-arm64.tar.gz"
      sha256 "1a2c6d0d332efe088aacc1c2b0a309f728fb19e3a63de8253e3c4b1afbd17ff9"
    end
    on_intel do
      url "https://github.com/narbs/ptui/releases/download/v2.9.0/ptui-2.9.0-mac-x86_64.tar.gz"
      sha256 "eebbc7625a41e307353aa5ed08f942362f3d0db26fada63f8db68261cc1a8c20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/narbs/ptui/releases/download/v2.9.0/ptui-2.9.0-aarch64.tar.gz"
      sha256 "63a8717c33c6b88931f398b319d961c9feca29e00a211b8bb7ec8901cd597390"
    end
    on_intel do
      url "https://github.com/narbs/ptui/releases/download/v2.9.0/ptui-2.9.0-x86_64.tar.gz"
      sha256 "d56b7499ef6642de9e4a01d869e92806248747a3ef715ffbf306a58eea32a9fb"
    end
  end

  def install
    bin.install "ptui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ptui --version")
  end
end
