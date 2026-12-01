# 由 scripts/release/homebrew-formula.mjs 產生，請勿手改；改版時重新產生。
class Speclink < Formula
  desc "Spec-Driven Development engine and toolkit"
  homepage "https://github.com/MomoChenisMe/speclink"
  version "0.22.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-darwin-arm64/-/cli-darwin-arm64-0.22.0.tgz"
      sha256 "d83394cd2c04f3eb99f080e7108fe4d739ca19a60106b4f04b4b476ad96a8855"
    else
      url "https://registry.npmjs.org/@speclink/cli-darwin-x64/-/cli-darwin-x64-0.22.0.tgz"
      sha256 "8ea66e76ac14c92ca6e6151383f27e69d20405d23ca3288645deea6f46f6e8c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-linux-arm64/-/cli-linux-arm64-0.22.0.tgz"
      sha256 "a0825b0a4b0f492a13604a67015850fd1b219e2afd8c009dc414e2f3f6550b43"
    else
      url "https://registry.npmjs.org/@speclink/cli-linux-x64/-/cli-linux-x64-0.22.0.tgz"
      sha256 "c5823a456b858f31eda66de4039b5834e036e8e9b01a9a58624055c3d8fb6bab"
    end
  end

  def install
    bin.install "speclink"
  end

  test do
    assert_match "0.22.0", shell_output("#{bin}/speclink --version")
  end
end
