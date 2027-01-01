class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.3.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.8/guards-md-v1.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "98b300b89953d1c957038550909893cee02c9e8651fd84e548b5f172385549db"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.8/guards-md-v1.3.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dccf8215bf56454c9b024cc46c131c8d0f323c8799d47b824febcd182966e7a"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.3.8", shell_output("#{bin}/mcp-guardrails --version")
  end
end
