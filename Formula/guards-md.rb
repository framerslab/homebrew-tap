class GuardsMd < Formula
  desc "Deterministic GUARDS.md 1.0 CLI and stdio MCP firewall"
  homepage "https://www.guards.md/"
  version "1.3.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.7/guards-md-v1.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "0465012e7e6c0898c2afc75a6844bd2c5410deaf3a232aba141ef26903fcc24a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.7/guards-md-v1.3.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d46da6b5fbda349ecb8cc0d3a1822b1cb1018d8932a39f55f0b31e6171c98f2"
    end
  end

  def install
    bin.install "guards-md"
    bin.install "mcp-guards"
  end

  test do
    assert_match "1.3.7", shell_output("#{bin}/guards-md --version")
  end
end
