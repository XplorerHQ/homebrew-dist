class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.9.0/codify-rs-0.9.0-darwin-arm64.tar.gz"
      sha256 "9e675e1f71387ccebfe6064ba5bfcbb098225ab1534f657319fea719aec8208b"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.9.0/codify-rs-0.9.0-darwin-x64.tar.gz"
      sha256 "47b5541ac3ed9807e3c9a89d8bf1c88ba1eb688bd020c4cc3fa2425865d79263"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.9.0/codify-rs-0.9.0-linux-arm64.tar.gz"
      sha256 "7d84b7db4d185f36092537759e66f778d2e8ae0b6945f4a0571dd23cd23bc778"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.9.0/codify-rs-0.9.0-linux-x64.tar.gz"
      sha256 "4b757f5509b03f42e781787294422dfeb4c95fcb7458ef58820b5ecc2a0ef617"
    end
  end

  version "0.9.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
