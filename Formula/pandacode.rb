class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.165/PandaCode-Linux-x86_64.AppImage"
  sha256 "1a84acf9b2780cb95fc73a4eba0e952cbddd3eef9770a8df802b13c7f60dd313"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.165/PandaCode-Linux-aarch64.AppImage"
      sha256 "5f9ec29cbbe24f351df70568a80725fe7d4f7786560c2908d0c506f35ae34a9a"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
