class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.0/codify-rs-0.7.0-darwin-arm64.tar.gz"
      sha256 "d056263576815f0bbe474413e97df7109b1c9748649dc89ddf75a59b6c6c9238"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.0/codify-rs-0.7.0-darwin-x64.tar.gz"
      sha256 "8f58aad11509a010617dd67a526aa3917455957ccf3b08da77a791c295d934cb"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.0/codify-rs-0.7.0-linux-arm64.tar.gz"
      sha256 "341adc9b8ec5fe363a218e3f5b44b283b1bc833302779384f0d0fd84e4b3c9cf"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.7.0/codify-rs-0.7.0-linux-x64.tar.gz"
      sha256 "0e739a5a4c8e8a62a3685425d5973a32c4da85b6b50ed64f051fc99a4d4329bc"
    end
  end

  version "0.7.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
