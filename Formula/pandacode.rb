class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.171/PandaCode-Linux-x86_64.AppImage"
  sha256 "5a92c5be5fd87b5ea10a34cc12dbf06c210964a0e42b5666359090a65ff3261d"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.171/PandaCode-Linux-aarch64.AppImage"
      sha256 "735cc642078d334e8ea3312df3b94268fe306d9ceab96c26a7dd3b19d996ed4f"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
