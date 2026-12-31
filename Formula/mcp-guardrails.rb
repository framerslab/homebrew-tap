class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.3.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.5/guards-md-v1.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "143b4d279527115909111bf39d62508fab617f7f25e7dafb4257c97c7618ed20"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.5/guards-md-v1.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b0ecd6acd64a4e64ea2c6a30d96c1b2583de6fb3485e5e2e72aa44b275b4bea"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.3.5", shell_output("#{bin}/mcp-guardrails --version")
  end
end
