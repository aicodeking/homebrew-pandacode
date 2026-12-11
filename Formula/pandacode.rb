class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.184/PandaCode-Linux-x86_64.AppImage"
  sha256 "f77af8c4b3d5b395519effa88dbe2fafe31c5f07babe1d94f3038f57dc873982"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.184/PandaCode-Linux-aarch64.AppImage"
      sha256 "36e8dd2d867749007af2400e4f4e0e9bd31b56d1553829d756707b8031cadf50"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
