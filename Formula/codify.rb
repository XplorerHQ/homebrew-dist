class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.14.0/codify-rs-0.14.0-darwin-arm64.tar.gz"
      sha256 "e486b8c7ae1d80b6bfcbdd1f970642fe1b0f57af26c9422f21eef4cc23310c30"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.14.0/codify-rs-0.14.0-darwin-x64.tar.gz"
      sha256 "21f6e8edb87a56f41247ad663b7dda658c226f741404f16409eb990f33f80111"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.14.0/codify-rs-0.14.0-linux-arm64.tar.gz"
      sha256 "b78ae7821b342da7c863c926263a4fc5674ed782e7dae73d3f57d7dfbeb927ba"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.14.0/codify-rs-0.14.0-linux-x64.tar.gz"
      sha256 "095958c7ba445c3df9855fcb2b0c9da4d77e04138132b9f7d3bfbb0956654a7a"
    end
  end

  version "0.14.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
