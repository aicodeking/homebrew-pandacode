class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.199/PandaCode-Linux-x86_64.AppImage"
  sha256 "a039286392aab54f4c39931e431bee14080310ff335a45eb9b633cf79e3d3acc"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.199/PandaCode-Linux-aarch64.AppImage"
      sha256 "a5c3963d890b183fd58352342b97e2321d46a746af75d03565ccd15f2298ea7b"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
