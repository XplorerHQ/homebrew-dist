class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.11.0/codify-rs-0.11.0-darwin-arm64.tar.gz"
      sha256 "dfcb8fa3536c88594fdbcfaff0f35b2b7f37ac9813ce12a20a5a4e13f5bb7c6f"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.11.0/codify-rs-0.11.0-darwin-x64.tar.gz"
      sha256 "d46238e028d2fe1dd2b2e7abe912e7df0d9bee06c9b9f20612a54a01c52f0c82"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.11.0/codify-rs-0.11.0-linux-arm64.tar.gz"
      sha256 "b8ad007b195e78784f66a4c9a6584b01406832f462aff8d032cc3e3a713d6dfd"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.11.0/codify-rs-0.11.0-linux-x64.tar.gz"
      sha256 "66ee3accd9c4fb6c08d61152dae7f1521977661af2985cb4fe5d3962051ede23"
    end
  end

  version "0.11.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
