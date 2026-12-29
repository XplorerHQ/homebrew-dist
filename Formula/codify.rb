class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.13.0/codify-rs-0.13.0-darwin-arm64.tar.gz"
      sha256 "7def8156d24d824dac65679208c701b26f16af0bb0a213bfb2125c3fcbf191a7"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.13.0/codify-rs-0.13.0-darwin-x64.tar.gz"
      sha256 "4a52ffd9eb178f8885a76faeb82d0462b8b6db0741c64af0f7a157866feaf064"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.13.0/codify-rs-0.13.0-linux-arm64.tar.gz"
      sha256 "81c1a54e65f8df8f16d8a72f435141ae3168f07101148d32e7181aef449ee186"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.13.0/codify-rs-0.13.0-linux-x64.tar.gz"
      sha256 "8a9753ae85d41a1880f91f2e796eac6538a54e0038310676798847696c124318"
    end
  end

  version "0.13.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
