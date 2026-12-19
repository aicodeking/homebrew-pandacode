class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.196/PandaCode-Linux-x86_64.AppImage"
  sha256 "defe016771351106874210d2320925021a594b2f2af082be3dfcd99438c84947"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.196/PandaCode-Linux-aarch64.AppImage"
      sha256 "0257fc22b6638cd9aa7f06c021d25747b8394a81e716a5c56debfc635def90e9"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
