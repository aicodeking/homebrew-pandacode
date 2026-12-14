class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.192/PandaCode-Linux-x86_64.AppImage"
  sha256 "68be087a5fa350f555fa10a22ef0d3cca38fe17ba27322bfc8c57f686283bb27"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.192/PandaCode-Linux-aarch64.AppImage"
      sha256 "075e19a32335e83aacec790f3a7e82f192c2c5ccfa50d32c7d5926112a051225"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
