class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.172/PandaCode-Linux-x86_64.AppImage"
  sha256 "2c357b414e9d54e67074dcf4f2f5ef661f95527464970f65a42aa1157b6b2dab"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.172/PandaCode-Linux-aarch64.AppImage"
      sha256 "8156def45761ac63f9787e5d19c7928545d4dbdb221c2ea7897ab17c76c2a388"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
