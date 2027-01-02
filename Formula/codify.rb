class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.19.0/codify-rs-0.19.0-darwin-arm64.tar.gz"
      sha256 "e57cd7527e7545731ce6691cd49413e1658f62fe941638297126d726bef836c3"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.19.0/codify-rs-0.19.0-darwin-x64.tar.gz"
      sha256 "6ab8a62ffbd7478f5e042cb85da17a192feaa1094efea8e4ae618a9c910f51ed"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.19.0/codify-rs-0.19.0-linux-arm64.tar.gz"
      sha256 "7c139ad2dda44231388982b41320a4e1d95610b5437b0045aa24719662d26186"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.19.0/codify-rs-0.19.0-linux-x64.tar.gz"
      sha256 "d2f7dff833f50920a67a7b2b9fdb2dab06f8d6c797ac3c926da9e8c7b39ec852"
    end
  end

  version "0.19.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
