class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.16.2/codify-rs-0.16.2-darwin-arm64.tar.gz"
      sha256 "88c2b48a560d447480c64640a56e3c80b21a6bb65c7044244935ce403632960b"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.16.2/codify-rs-0.16.2-darwin-x64.tar.gz"
      sha256 "380566898e20b19b7c434bdfba6527a74e84c04bc11f78a42fbd3b0ccb821bd7"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.16.2/codify-rs-0.16.2-linux-arm64.tar.gz"
      sha256 "520bf5856b835075a31bf306b527ffd07875779d887093407d0c215e830e0b43"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.16.2/codify-rs-0.16.2-linux-x64.tar.gz"
      sha256 "f5895040a886f77617ad21372ebcf944ac5d00a8e6bd74d0ceda5deebfdf155a"
    end
  end

  version "0.16.2"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
