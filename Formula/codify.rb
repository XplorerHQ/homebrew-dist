class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.15.0/codify-rs-0.15.0-darwin-arm64.tar.gz"
      sha256 "43d3dc969258de9e0b108bb170f65a3434ddeb0c0b197eada4e9de699a5ffbdc"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.15.0/codify-rs-0.15.0-darwin-x64.tar.gz"
      sha256 "6f14566fc40c6b293bd8af71fe99702d17c12db0dc07f597342d61aa591fd08e"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.15.0/codify-rs-0.15.0-linux-arm64.tar.gz"
      sha256 "df39db461341873bfb5c13036811cae6c11f4cc4513eb6773735096130fe0d51"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.15.0/codify-rs-0.15.0-linux-x64.tar.gz"
      sha256 "a7ff1717226db18ff4ddd25f6f8f715686d2083b1628ecb9c83e86e191d60f97"
    end
  end

  version "0.15.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
