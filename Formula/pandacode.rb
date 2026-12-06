class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.173/PandaCode-Linux-x86_64.AppImage"
  sha256 "e14c2dcb5aa63929120ed265cbd9e326a27f7471170370108f5329394bd98e7c"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.173/PandaCode-Linux-aarch64.AppImage"
      sha256 "90097d3e4f1d9d658e3d04c2e35cfa8c479cf0314106e25df10e8ae6758687b2"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
