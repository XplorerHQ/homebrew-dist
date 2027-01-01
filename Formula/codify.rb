class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.18.0/codify-rs-0.18.0-darwin-arm64.tar.gz"
      sha256 "b7a21e22f19f505312b89247cc007d263a536cf05533eade782cef4de7c74266"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.18.0/codify-rs-0.18.0-darwin-x64.tar.gz"
      sha256 "6c159e146d9dba6df9dc8cf6b578cb982920f35a2ac31b510123a5f94e3031fc"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.18.0/codify-rs-0.18.0-linux-arm64.tar.gz"
      sha256 "51b9f95e87245666276f85ebe6388f36e2d42c9955d30629254e619175a07596"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.18.0/codify-rs-0.18.0-linux-x64.tar.gz"
      sha256 "c14fb938dc44aa698da0906637605cbbedc891959fe7b15c9f5374413aa7209c"
    end
  end

  version "0.18.0"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
