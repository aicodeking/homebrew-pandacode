class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.198/PandaCode-Linux-x86_64.AppImage"
  sha256 "51d99bf1cbe5ec660d406d44ce66500577476deb6f3ae26190efb0035052e15f"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.198/PandaCode-Linux-aarch64.AppImage"
      sha256 "60dacfeeb84c9d10c87ca26d385d15d94d2e208794be34b1fd2a6c28f73f04ac"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
