class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.4.0/codify-rs-0.4.0-darwin-arm64.tar.gz"
      sha256 "84518d62ce0d4e801e1342bb5301ff45efb58423191150d84adb00ceb03ea9f0"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.4.0/codify-rs-0.4.0-darwin-x64.tar.gz"
      sha256 "8201ccd35876649d0c09d08632049f5905ea0bdbca4e9974957220bf176ef044"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.4.0/codify-rs-0.4.0-linux-arm64.tar.gz"
      sha256 "cd1f9723d45bfea8d60a2a574181844105f6c9a69a96a216b04a45bf7296dcf6"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.4.0/codify-rs-0.4.0-linux-x64.tar.gz"
      sha256 "878d8e880e9ddfe27e2d8d8f9737a345a951dfc3b72d78857980c8fad370030a"
    end
  end

  version "0.4.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
