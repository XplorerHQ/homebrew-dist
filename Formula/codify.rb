class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.1/codify-rs-0.7.1-darwin-arm64.tar.gz"
      sha256 "d31a00ce3b5b9a937f0802751dd51607c2c69017dcf6abe3ef2599314f55e19a"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.1/codify-rs-0.7.1-darwin-x64.tar.gz"
      sha256 "1373a9b0d9c7305867fde4b13b82e31e68787ed6a394a3c27fe6eeec2c647e0f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.1/codify-rs-0.7.1-linux-arm64.tar.gz"
      sha256 "8faad06e878f5e3dea89950cbc06a1e8bbb8591e07b481e17e8471eb284143fe"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.1/codify-rs-0.7.1-linux-x64.tar.gz"
      sha256 "a3e121082afd0191bbc12c2f98a517d1b5802a810a7492864a108b8e1ddb778a"
    end
  end

  version "0.7.1"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
