class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.175/PandaCode-Linux-x86_64.AppImage"
  sha256 "187f40080c9d01e279656735474adb7b2a36ef77625ec2d52d877d3903d76b8c"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.175/PandaCode-Linux-aarch64.AppImage"
      sha256 "68d2fa74bd491b08c0a7d04aaddb40624843c94a72221e41cfde8fcb59e05106"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
