# 由 scripts/release/homebrew-formula.mjs 產生，請勿手改；改版時重新產生。
class Speclink < Formula
  desc "Spec-Driven Development engine and toolkit"
  homepage "https://github.com/MomoChenisMe/speclink"
  version "0.23.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-darwin-arm64/-/cli-darwin-arm64-0.23.0.tgz"
      sha256 "8ad27ad63b27246fafadb2d3fc791381f137c06caea97c637202273c2346bc71"
    else
      url "https://registry.npmjs.org/@speclink/cli-darwin-x64/-/cli-darwin-x64-0.23.0.tgz"
      sha256 "de07c4cc17304921d431fd882cb96e2c1c48b0c2e3e91c56ab654e350801f77c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-linux-arm64/-/cli-linux-arm64-0.23.0.tgz"
      sha256 "366d07120c9476b9eb86d8392f325d9f55ba7d94f5bec293262b2b58c1485d6a"
    else
      url "https://registry.npmjs.org/@speclink/cli-linux-x64/-/cli-linux-x64-0.23.0.tgz"
      sha256 "f3bc41bf4ca0550abe3eccbeaba6b002efbde24aed03ad60af6037c2659ea089"
    end
  end

  def install
    bin.install "speclink"
  end

  test do
    assert_match "0.23.0", shell_output("#{bin}/speclink --version")
  end
end
