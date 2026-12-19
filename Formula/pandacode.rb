class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.197/PandaCode-Linux-x86_64.AppImage"
  sha256 "95feabd077a8b5a100f5fe93a289c8e486d5e7529ea2722c94b340c73a564d96"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.197/PandaCode-Linux-aarch64.AppImage"
      sha256 "2ce3637f8a7ae27bc1084745356cc70879fe16997dbdd9c143dc97bdca484455"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
