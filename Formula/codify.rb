class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.3.0/codify-rs-0.3.0-darwin-arm64.tar.gz"
      sha256 "2d233b82f9f1b1c09c9f7d9b13729f901baa0c213460a4d2a4c83fab0280fc01"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.3.0/codify-rs-0.3.0-darwin-x64.tar.gz"
      sha256 "d9aa597c783ae20e9cb9e2236e65d9ec2bf195eb2ca8396ce2a1d3a2411dac94"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.3.0/codify-rs-0.3.0-linux-arm64.tar.gz"
      sha256 "1180733180eb4c87e061fe2bf65c6e08ff38e86257e9185e5fcce781287ebd1d"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.3.0/codify-rs-0.3.0-linux-x64.tar.gz"
      sha256 "033127745b3422100ac2c2b38567b9fd79abc5518b6521e9aa24080604df63c5"
    end
  end

  version "0.3.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
