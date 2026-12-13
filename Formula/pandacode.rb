class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.191/PandaCode-Linux-x86_64.AppImage"
  sha256 "ab96f0996968f9ea1edf9fc0d86341d83293a375e7ea228bf3f57942aea9013f"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.191/PandaCode-Linux-aarch64.AppImage"
      sha256 "90267f949f6efc04e25f749d5b35d31ad9ca6e89cbbab48baae638e9056d4aa4"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
