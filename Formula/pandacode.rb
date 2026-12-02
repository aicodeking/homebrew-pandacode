class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.168/PandaCode-Linux-x86_64.AppImage"
  sha256 "e6745ad3f355e7c8fc7c050317f9780e3fa7548fac0ff340437ab3e7f5a9a3d9"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.168/PandaCode-Linux-aarch64.AppImage"
      sha256 "c08cdb73b703e27a23fa6856e46b432d00a8d3077950a11e409586c4d75bbd3a"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
