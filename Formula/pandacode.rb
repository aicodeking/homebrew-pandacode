class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.182/PandaCode-Linux-x86_64.AppImage"
  sha256 "1f41b443159eda1fd4120c953bf243948b948aab3618265f03b4f370cc54faec"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.182/PandaCode-Linux-aarch64.AppImage"
      sha256 "9fd233112967c99439b1ac9c731ad63a2e93bf13fc72c83955c4e5fd78ec0922"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
