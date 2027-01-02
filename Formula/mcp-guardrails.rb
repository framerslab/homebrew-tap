class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.6.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.3/guards-md-v1.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "0c3c2cb84aec19e2339cb4384bbefc37e5734cd527dce84090f8381bf0c4feb9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.6.3/guards-md-v1.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a57161d3a02b3e6d0ee582ef402f0c553f010d63adc10eef70d564b7accf78e"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.6.3", shell_output("#{bin}/mcp-guardrails --version")
  end
end
