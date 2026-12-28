class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.0/codify-rs-0.10.0-darwin-arm64.tar.gz"
      sha256 "b96c81e38f533ff7876c4f0aa66e9eb7bc1c40602302c0fdc4fb42c5aa89ccbe"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.0/codify-rs-0.10.0-darwin-x64.tar.gz"
      sha256 "6a94e78e6f887264118f292ab49d3c5787dc6a8648bdb27acf68388e80c8ca45"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.0/codify-rs-0.10.0-linux-arm64.tar.gz"
      sha256 "7041ff0218de6a11fd98a8c82522611a4b72343a9e9227d5c6bd5a586bad3669"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.0/codify-rs-0.10.0-linux-x64.tar.gz"
      sha256 "0062968370d7ecbc15483830dbf0d1fa07c8f801a1f1b7756b3301bd5e746b95"
    end
  end

  version "0.10.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
