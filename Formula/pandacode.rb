class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.188/PandaCode-Linux-x86_64.AppImage"
  sha256 "542b0a12b348524c704a8cf102f9bf79062289c332091db609608fffc2a899d2"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.188/PandaCode-Linux-aarch64.AppImage"
      sha256 "3a5551e9e4386db3c3872c194c85334a5da597cf480f6a6d10111237c58b1c8f"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
