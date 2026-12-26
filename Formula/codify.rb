class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.0/codify-rs-0.8.0-darwin-arm64.tar.gz"
      sha256 "f835549a6410e850b2e30f628910102b0c98541811f786bc90876ff2af8c9838"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.0/codify-rs-0.8.0-darwin-x64.tar.gz"
      sha256 "d3491c62fa401cdab975e268ac536fd2182f5c3c8f9156785c6a88cec1215382"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.0/codify-rs-0.8.0-linux-arm64.tar.gz"
      sha256 "22e33e20dcb300f0b36542fdaad43bf8ed4ffbc15121b9819c585aedbef7e5b5"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.0/codify-rs-0.8.0-linux-x64.tar.gz"
      sha256 "236b49d345e7d3d21be03f08c5ba3625cf1988ec542c983b4783d32b7e3dc416"
    end
  end

  version "0.8.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
