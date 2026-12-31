class McpGuardrails < Formula
  desc "Deterministic GUARDS.md 1.0 stdio MCP firewall alias (mcp-guardrails)"
  homepage "https://www.guards.md/"
  version "1.3.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.3/guards-md-v1.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "4aff73631b13d497fcff1630bbf3963825d2eb81d4242c7b159a5c3a51d920c8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/framerslab/guards.md/releases/download/v1.3.3/guards-md-v1.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8410ff5bc5b67dae4ee48148813fd7d35885f5846af07364dab38ceea3f9d36a"
    end
  end

  def install
    bin.install "mcp-guardrails"
  end

  test do
    assert_match "1.3.3", shell_output("#{bin}/mcp-guardrails --version")
  end
end
