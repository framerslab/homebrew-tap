class GuardsMd < Formula
  desc "Deterministic GUARDS.md 1.0 CLI and stdio MCP firewall"
  homepage "https://www.guards.md/"
  version "1.6.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.0/guards-md-v1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "80d949ce05bede2184224cb41d2d96e00bf042fa368f50ce502335b2088402ee"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.0/guards-md-v1.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de48b4fd8ca6a92c403ad3b5309133221c0c973f34fc6e3fbee52ca714683dd9"
    end
  end

  def install
    bin.install "guards-md"
    bin.install "mcp-guards"
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/guards-md --version")
  end
end
