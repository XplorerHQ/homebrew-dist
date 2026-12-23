class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.6.0/codify-rs-0.6.0-darwin-arm64.tar.gz"
      sha256 "91bb082d3ed3d98fe901d654eabb4598ea410cbbbb9340f8ae16753668e7534b"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.6.0/codify-rs-0.6.0-darwin-x64.tar.gz"
      sha256 "c8692001aeb327217f74a48d660b06571162515cb1c28adf23c646ae302bcbdc"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.6.0/codify-rs-0.6.0-linux-arm64.tar.gz"
      sha256 "d9910e90643da9cf8491134f05f0cd8dbd546984244543b84372a8e92e03ae56"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.6.0/codify-rs-0.6.0-linux-x64.tar.gz"
      sha256 "f9e1aa3c77cae216d28dd3d3e8c53461fdbed039751e2cf34aaa6d8352736e87"
    end
  end

  version "0.6.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
