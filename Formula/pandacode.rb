class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.167/PandaCode-Linux-x86_64.AppImage"
  sha256 "548d6ab15ffb85b169ac794b5b1ec12ffa6bc9baeefcfa8ed159ba8ab8c2d7e7"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.167/PandaCode-Linux-aarch64.AppImage"
      sha256 "ca717a4ed5c4869ce957d05f17355931935b7650c1bc61cdd70a4fc3d44301c0"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
