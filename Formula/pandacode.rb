class Pandacode < Formula
  desc "Desktop workspace for coding agents"
  homepage "https://github.com/aicodeking/pandacode"
  url "https://github.com/aicodeking/pandacode/releases/download/v0.3.194/PandaCode-Linux-x86_64.AppImage"
  sha256 "53b9e4702b8a32ad56f51df8c2270630e74509a78aae192afd2ac79b4b2e4a1f"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/aicodeking/pandacode/releases/download/v0.3.194/PandaCode-Linux-aarch64.AppImage"
      sha256 "025231c699c22d14cd1d72be56741cb230ae787981788d1fac00f85c8c2fb4c8"
    end
  end

  def install
    bin.install Dir["PandaCode-Linux-*.AppImage"].first => "pandacode"
  end

  test do
    assert_predicate bin/"pandacode", :executable?
  end
end
