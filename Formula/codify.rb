class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.2.0/codify-rs-0.2.0-darwin-arm64.tar.gz"
      sha256 "e79afb7e5e40f300047a3cab1dae3afcbb8b614b46aee8afbbbcfdc1456b912d"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.2.0/codify-rs-0.2.0-darwin-x64.tar.gz"
      sha256 "74c38dc8a827e0305cb2d4d9de7c3db0cbda57119f0e8531603e78df54ce75bd"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.2.0/codify-rs-0.2.0-linux-arm64.tar.gz"
      sha256 "1504a19e212ada044776a3f5efd8bcbf849982e69c5b1a6642f88a622580d0d7"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.2.0/codify-rs-0.2.0-linux-x64.tar.gz"
      sha256 "94795dace6f1f7605f9a52f290f3459336f7a7e484638c00180732374ffc41f2"
    end
  end

  version "0.2.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
