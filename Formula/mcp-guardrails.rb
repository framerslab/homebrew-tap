class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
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
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.3.1", shell_output("#{bin}/mcp-guardrails --version")
  end
end
