# 由 scripts/release/homebrew-formula.mjs 產生，請勿手改；改版時重新產生。
class Speclink < Formula
  desc "Spec-Driven Development engine and toolkit"
  homepage "https://github.com/MomoChenisMe/speclink"
  version "0.24.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-darwin-arm64/-/cli-darwin-arm64-0.24.0.tgz"
      sha256 "d0fef102592fe689e4cc55d3d547010482ab842fb5937bb6131fc4cbd83b6806"
    else
      url "https://registry.npmjs.org/@speclink/cli-darwin-x64/-/cli-darwin-x64-0.24.0.tgz"
      sha256 "2cf558e321a34ee92533147b3a01944084e969d3b4a820b85e8f67879de46cfb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-linux-arm64/-/cli-linux-arm64-0.24.0.tgz"
      sha256 "2d0f824acfd7161ceee5dcdd912c529fdf5f1d5b96fc42d0d0ec60e0b1c8e946"
    else
      url "https://registry.npmjs.org/@speclink/cli-linux-x64/-/cli-linux-x64-0.24.0.tgz"
      sha256 "eea41223176c521e211a0a84d1647f9db3e0c7896ad82c702f5960d5b52d02f4"
    end
  end

  def install
    bin.install "speclink"
  end

  test do
    assert_match "0.24.0", shell_output("#{bin}/speclink --version")
  end
end
