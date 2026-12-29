class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.12.0/codify-rs-0.12.0-darwin-arm64.tar.gz"
      sha256 "2e285d1aaf57acf78ac5730b75c5e6a1bd2a255005a6235bc1f7fde7ed062e82"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.12.0/codify-rs-0.12.0-darwin-x64.tar.gz"
      sha256 "bbe04be9383e3d50af257f2bf9be8e7bd1a566fcc98bba14d86288321489827e"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.12.0/codify-rs-0.12.0-linux-arm64.tar.gz"
      sha256 "55f7f5117322b96cad16d8997347d55364f6e774b99968a5101d73c2438ee9c7"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.12.0/codify-rs-0.12.0-linux-x64.tar.gz"
      sha256 "49b03fd968e2b01b543e5c186cb8596f5c4718c58952be0a06f91b016f851904"
    end
  end

  version "0.12.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
