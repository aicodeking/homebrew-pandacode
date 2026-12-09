class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.180/PandaCode-Linux-x86_64.AppImage"
  sha256 "2cf4ccef3e41d85cfdfc8e2130e9c0e7fd043c3f239f8e0c8598c5502110801c"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.180/PandaCode-Linux-aarch64.AppImage"
      sha256 "73e65f533bfbc600aafddf104088679991dcac25f656d81860ef7a81c29461d7"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
