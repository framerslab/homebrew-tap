class GuardsMd < Formula
  desc "Deterministic GUARDS.md 1.0 CLI and stdio MCP firewall"
  homepage "https://www.guards.md/"
  version "1.3.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.1/guards-md-v1.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "3d0b85263dc9f11a1ed00253ec7c8e1908d6c28e338ef17a47401d2381240a33"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.1/guards-md-v1.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e167c2efe6ae8eddb2a9374ca3721ff67fb323863262cbc4119659fd28b48e0"
    end
  end

  def install
    bin.install "guards-md"
    bin.install "mcp-guards"
  end

  test do
    assert_match "1.3.1", shell_output("#{bin}/guards-md --version")
  end
end
