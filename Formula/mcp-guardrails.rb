class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.6.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.1/guards-md-v1.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "58f54419fbe09a53bde92e3b53633f814ca8bdc9473924535a9251a9f9edcc8f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.1/guards-md-v1.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03b05fb34d53860af64ffe3a2ed2f7f53ab5e61ad4db62f862e22df60cd0323a"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.6.1", shell_output("#{bin}/mcp-guardrails --version")
  end
end
