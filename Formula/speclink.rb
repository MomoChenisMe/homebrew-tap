# 由 scripts/release/homebrew-formula.mjs 產生，請勿手改；改版時重新產生。
class Speclink < Formula
  desc "Spec-Driven Development engine and toolkit"
  homepage "https://github.com/MomoChenisMe/speclink"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-darwin-arm64/-/cli-darwin-arm64-0.21.0.tgz"
      sha256 "2a1f550992d81760651267a44769fdb861fb8c481c81b74f55d3f8526d771618"
    else
      url "https://registry.npmjs.org/@speclink/cli-darwin-x64/-/cli-darwin-x64-0.21.0.tgz"
      sha256 "d31f5c98726c39aa3c16a607eba05f69efc1bddc9011e859556b2cc0329c881e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@speclink/cli-linux-arm64/-/cli-linux-arm64-0.21.0.tgz"
      sha256 "7536a8233d299bc07be669b8c5336eb1b0c79724a8ad497c46114a5b083d5fdb"
    else
      url "https://registry.npmjs.org/@speclink/cli-linux-x64/-/cli-linux-x64-0.21.0.tgz"
      sha256 "b45cc1ef53acfcd28952c02dbd566e696ea9f43aa914569725461a0ba50d1b68"
    end
  end

  def install
    bin.install "speclink"
  end

  test do
    assert_match "0.21.0", shell_output("#{bin}/speclink --version")
  end
end
