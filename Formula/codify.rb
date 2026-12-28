class Codify < Formula
  desc "Multi-language L/N/C/P function metrics over tree-sitter"
  homepage "https://github.com/XplorerHQ/xplorer-community"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.1/codify-rs-0.10.1-darwin-arm64.tar.gz"
      sha256 "bc6ccbb5a24f584d61b121ad3764b01cfddc7bc40b615da8754239e8a3a3673e"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.1/codify-rs-0.10.1-darwin-x64.tar.gz"
      sha256 "11546e0e3269e03b818bbd04f1a08e508852beb945b4323f5e5299c3c7f477c7"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.1/codify-rs-0.10.1-linux-arm64.tar.gz"
      sha256 "f21e4498230194ecc481eb4eb78437bf792fd25e02f7dd90489677a5f1489398"
    else
      url "https://github.com/XplorerHQ/xplorer-community/releases/download/codify-rs-v0.10.1/codify-rs-0.10.1-linux-x64.tar.gz"
      sha256 "f1507901a4deba134b6b16a6ba9fa10acb3af52082e7cd53cd4265ac9cde11f1"
    end
  end

  version "0.10.1"
  license :cannot_represent
  conflicts_with "codify-rs", because: "both install the codify-rs executable"

  def install
    bin.install "codify-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codify-rs --version")
  end
end
