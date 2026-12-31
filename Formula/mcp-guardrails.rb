class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.3.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.6/guards-md-v1.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "ccec9bfb34ea7dc596b4220469ec3f7dba162b716bd699c746b5f11004ddd906"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.6/guards-md-v1.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48bc28eef636336e01ef2e9c5e995b6caaaf08502a7692cf0a9f162f8a494caa"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.3.6", shell_output("#{bin}/mcp-guardrails --version")
  end
end
