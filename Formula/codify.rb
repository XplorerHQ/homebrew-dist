class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.5.0/codify-rs-0.5.0-darwin-arm64.tar.gz"
      sha256 "f7dfe39292d456d3d71723aad388a6ea0039963689e391048befbcdb3193b610"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.5.0/codify-rs-0.5.0-darwin-x64.tar.gz"
      sha256 "95249b7a17c7956a1820ebb0d137efe452c855920993606e9eea8f09bb60a9a4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.5.0/codify-rs-0.5.0-linux-arm64.tar.gz"
      sha256 "108f3526b8b0efb9fcab91bc4fa34f3bd0f7d6d2b1c7453d11579da5ec75c2eb"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.5.0/codify-rs-0.5.0-linux-x64.tar.gz"
      sha256 "17ca6b9a535a6c091140f21bbecd13d0a2ee276e5d75b5ffd0877ab53b5b5e0f"
    end
  end

  version "0.5.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
