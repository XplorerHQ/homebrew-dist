class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.1/codify-rs-0.8.1-darwin-arm64.tar.gz"
      sha256 "31b6f93e024319413e5f70c4713df4686454fdf72d1d5e305887a3abbd895679"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.1/codify-rs-0.8.1-darwin-x64.tar.gz"
      sha256 "5ebc35f6fda0c889c3aec8a820d811c3ff7ce8125834a40a4caf8dd1186e92b1"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.1/codify-rs-0.8.1-linux-arm64.tar.gz"
      sha256 "4ecb671a3485f2b227710bdf081d2022e8bb436b9d54ad9a8d6832af8bffeecc"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.8.1/codify-rs-0.8.1-linux-x64.tar.gz"
      sha256 "7db2df7d1669f2230e4907f758c9d36c8ef604bc14657c534e19398424066d4f"
    end
  end

  version "0.8.1"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
