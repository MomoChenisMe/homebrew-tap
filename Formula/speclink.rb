# 由 scripts/release/homebrew-formula.mjs 產生，請勿手改；改版時重新產生。
class Speclink < Formula
  desc "Spec-Driven Development engine and toolkit"
  homepage "https://github.com/MomoChenisMe/speclink"
  version "0.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-darwin-arm64/-/cli-darwin-arm64-0.25.0.tgz"
      sha256 "7d1d0aa010a089b972bb7434b60e8ab31581e65184b08a480d9e41b8992e071c"
    else
      url "https://registry.npmjs.org/@speclink/cli-darwin-x64/-/cli-darwin-x64-0.25.0.tgz"
      sha256 "7a619b7ebfc9a0bcb42bcd867148103ff18bdbafe307c4a84ae1309457d7514e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-linux-arm64/-/cli-linux-arm64-0.25.0.tgz"
      sha256 "a152692f1f36beff07500c8a41527e3b5e791dc88d73d8d81987c3fac1385fa4"
    else
      url "https://registry.npmjs.org/@speclink/cli-linux-x64/-/cli-linux-x64-0.25.0.tgz"
      sha256 "fabdf07af6d75345471eccdcb4b3898a394254eefb6a338065be26b5b1c0063b"
    end
  end

  def install
    bin.install "speclink"
  end

  test do
    assert_match "0.25.0", shell_output("#{bin}/speclink --version")
  end
end
