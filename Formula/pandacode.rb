class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.200/PandaCode-Linux-x86_64.AppImage"
  sha256 "5688a15d74d8dd3068b42cfcff42926b4b160b3c356449085efdb474939772c0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.200/PandaCode-Linux-aarch64.AppImage"
      sha256 "82d9b634406b42b6846f04a977068d14260a2adb49ebf16e814e763bd4e568fc"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
