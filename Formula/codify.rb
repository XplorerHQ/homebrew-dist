class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.17.0/codify-rs-0.17.0-darwin-arm64.tar.gz"
      sha256 "5a64ee551aa0662bbe2f467cb6e9f95da0fab15f6370f3f71454e4f76ae27721"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.17.0/codify-rs-0.17.0-darwin-x64.tar.gz"
      sha256 "32011e91287bf23dea1fad274238da6da3fc20df0e7d22ad840441ba215d0d7c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.17.0/codify-rs-0.17.0-linux-arm64.tar.gz"
      sha256 "680bfe66af34b7e15c93ccee0f5dfaba547ae92e63e9f17a372650497a4dfe43"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.17.0/codify-rs-0.17.0-linux-x64.tar.gz"
      sha256 "e9c2dc6fcaecc872c66ac6b0a9a7a98524e05d7aca3e752b8728abc8ef72e2c3"
    end
  end

  version "0.17.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
